package com.example.HotelBooking.dtos;

import com.example.HotelBooking.enums.UserRole;
import jakarta.validation.constraints.NotBlank;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class RegistrationRequest {

    @NotBlank(message = "first name is required!")
    private String firstName;

    @NotBlank(message = "last name is required!")
    private String lastName;

    @NotBlank(message = "email is required!")
    private String email;

    @NotBlank(message = "phone number is required!")
    private String phoneNumber;

    private UserRole role; //optional

    @NotBlank(message = "password is required!")
    private String password;
}
