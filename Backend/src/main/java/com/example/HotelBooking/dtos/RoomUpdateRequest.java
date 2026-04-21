package com.example.HotelBooking.dtos;

import com.example.HotelBooking.enums.RoomType;
import lombok.Data;
import org.springframework.web.multipart.MultipartFile;
import java.math.BigDecimal;

@Data
public class RoomUpdateRequest {

    private Long id;
    private Integer roomNumber;
    private RoomType type;
    private BigDecimal pricePerNight;
    private Integer capacity;
    private String description;
    private MultipartFile imageFile;
}
