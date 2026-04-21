package com.example.HotelBooking.services.impl;

import com.example.HotelBooking.dtos.Response;
import com.example.HotelBooking.dtos.RoomDTO;
import com.example.HotelBooking.entities.Room;
import com.example.HotelBooking.enums.RoomType;
import com.example.HotelBooking.exceptions.InvalidBookingStateAndDateException;
import com.example.HotelBooking.exceptions.NotFoundException;
import com.example.HotelBooking.repositories.RoomRepository;
import com.example.HotelBooking.services.RoomService;
import jakarta.mail.Multipart;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.modelmapper.ModelMapper;
import org.modelmapper.TypeToken;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import java.io.File;
import java.math.BigDecimal;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.time.LocalDate;
import java.util.Arrays;
import java.util.List;
import java.util.UUID;

@Service
@RequiredArgsConstructor
@Slf4j
public class RoomServiceImpl implements RoomService {

    private final RoomRepository roomRepository;

    private final ModelMapper modelMapper;

    //private final static String IMAGE_DIRECTORY = System.getProperty("user.dir") + "/product-image";

    private final static String IMAGE_DIRECTORY_FRONTEND = "/Users/abhijitsoudi/Desktop/Spring_Framework/Hotel-Angular/src/assets/rooms/";

    @Override
    public Response addRoom(RoomDTO roomDTO, MultipartFile imageFile) {
        Room roomToSave = modelMapper.map(roomDTO, Room.class);
        if(imageFile != null) {
            String imagePath = saveImageToFrontend(imageFile);
            roomToSave.setImageUrl(imagePath);
        }

        roomRepository.save(roomToSave);

        return Response.builder()
                .status(200)
                .message("room added successfully")
                .build();
    }

    @Override
    public Response updateRoom(Long id, RoomDTO roomDTO, MultipartFile imageFile) {
        Room existingRoom = roomRepository.findById(id)
                .orElseThrow(() -> new NotFoundException("Room does not exist"));

        System.out.println("Image file: " + imageFile);
        System.out.println("Is empty: " + (imageFile != null ? imageFile.isEmpty() : "null"));


        if(imageFile != null && !imageFile.isEmpty()){
            String imagePath = saveImageToFrontend(imageFile);
            existingRoom.setImageUrl(imagePath);
        }

        if(roomDTO.getRoomNumber() != null && roomDTO.getRoomNumber() >= 0){
            existingRoom.setRoomNumber(roomDTO.getRoomNumber());
        }

        if(roomDTO.getPricePerNight() != null && roomDTO.getPricePerNight().compareTo(BigDecimal.ZERO) >= 0){
            existingRoom.setPricePerNight(roomDTO.getPricePerNight());
        }

        if(roomDTO.getCapacity() != null && roomDTO.getCapacity() > 0){
            existingRoom.setCapacity(roomDTO.getCapacity());
        }

        if(roomDTO.getType() != null) existingRoom.setType(roomDTO.getType());

        if(roomDTO.getDescription() != null) existingRoom.setDescription(roomDTO.getDescription());

        roomRepository.save(existingRoom);

        return Response.builder()
                .status(200)
                .message("Room updated successfully")
                .build();
    }

    @Override
    public Response getAllRooms() {
        List<Room> roomList = roomRepository.findAll(Sort.by(Sort.Direction.DESC, "id"));
        List<RoomDTO> roomDTOList = modelMapper.map(roomList, new TypeToken<List<RoomDTO>>(){}.getType());

        return Response.builder()
                .status(200)
                .message("success")
                .rooms(roomDTOList)
                .build();
    }

    @Override
    public Response getRoomById(Long id) {
        Room room = roomRepository.findById(id)
                .orElseThrow(() -> new NotFoundException("Room not found"));
        RoomDTO roomDTO = modelMapper.map(room, RoomDTO.class);

        return Response.builder()
                .status(200)
                .message("success")
                .room(roomDTO)
                .build();
    }

    @Override
    public Response deleteRoom(Long id) {

        if(!roomRepository.existsById(id)){
            throw new NotFoundException("Room not found");
        }

        roomRepository.deleteById(id);

        return Response.builder()
                .status(200)
                .message("Room Deleted successfully")
                .build();
    }

    @Override
    public Response getAvailableRooms(LocalDate checkInDate, LocalDate checkOutDate, RoomType roomType) {

        //VALIDATION: Ensure check in date is not before today
        if(checkInDate.isBefore(LocalDate.now())){
            throw new InvalidBookingStateAndDateException("Check in date cannot be before today");
        }

        //VALIDATION: Ensure check out date is not before check in date
        if(checkOutDate.isBefore(checkInDate)){
            throw new InvalidBookingStateAndDateException("Check out date must be before check in date");
        }

        //VALIDATION: Ensure check in date is not same as check out date
        if(checkOutDate.isEqual(checkInDate)){
            throw new InvalidBookingStateAndDateException("Check in date cannot be equal to check out date");
        }

        List<Room> roomList = roomRepository.findAvailableRooms(checkInDate, checkOutDate, roomType);
        List<RoomDTO> roomDTOList = modelMapper.map(roomList, new TypeToken<List<RoomDTO>>(){}.getType());

        return Response.builder()
                .status(200)
                .message("success")
                .rooms(roomDTOList)
                .build();
    }

    @Override
    public List<RoomType> getAllRoomTypes() {
        return Arrays.asList(RoomType.values());
    }

    @Override
    public Response searchRoom(String input) {
        List<Room> roomList = roomRepository.searchRooms(input);
        List<RoomDTO> roomDTOList = modelMapper.map(roomList, new TypeToken<List<RoomDTO>>(){}.getType());

        return Response.builder()
                .status(200)
                .message("success")
                .rooms(roomDTOList)
                .build();
    }

    //SAVE IMAGES TO DIRECTORY

//    private String saveImage(MultipartFile imageFile) {
//        if(!imageFile.getContentType().startsWith("image/")){
//            throw new IllegalArgumentException("Only Image File is allowed");
//        }
//
//        //Create directory if it doesn't exist
//        File directory = new File(IMAGE_DIRECTORY);
//
//        if(!directory.exists()){
//            directory.mkdir();
//        }
//
//        //Generate Unique file name for the image
//        String uniqueFileName = UUID.randomUUID() + "_" + imageFile.getOriginalFilename();
//        String imagePath = IMAGE_DIRECTORY + uniqueFileName;
//
//        try {
//            File destinationFile = new File(imagePath);
//            imageFile.transferTo(destinationFile);
//        } catch (Exception ex){
//            throw new IllegalArgumentException(ex.getMessage());
//        }
//
//        return imagePath;
//    }

    // SAVE IMAGE TO FRONTEND FOLDER
    private String saveImageToFrontend(MultipartFile imageFile) {
        if(!imageFile.getContentType().startsWith("image/")){
            throw new IllegalArgumentException("Only Image File is allowed");
        }

        // Absolute path to Angular assets
        String uploadDir = "/Users/abhijitsoudi/Desktop/Spring_Framework/Hotel-Angular/src/assets/rooms/";

        //Create directory if it doesn't exist
        File directory = new File(IMAGE_DIRECTORY_FRONTEND);

        if(!directory.exists()){
            //directory.mkdir();
            directory.mkdirs();
        }

        //Generate Unique file name for the image
        String uniqueFileName = UUID.randomUUID() + "_" + imageFile.getOriginalFilename();
        //String imagePath = IMAGE_DIRECTORY_FRONTEND + uniqueFileName;


        try {
//            File destinationFile = new File(imagePath);
//            imageFile.transferTo(destinationFile);

                Path path = Paths.get(IMAGE_DIRECTORY_FRONTEND, uniqueFileName);
                Files.write(path, imageFile.getBytes());
        } catch (Exception ex){
            throw new IllegalArgumentException(ex.getMessage());
        }

        //return "/Users/abhijitsoudi/Desktop/Hotel-Angular/src/assets/rooms/" + uniqueFileName;
        System.out.println("Saving image to: " + IMAGE_DIRECTORY_FRONTEND + uniqueFileName);
        return "assets/rooms/" + uniqueFileName;
    }
}
