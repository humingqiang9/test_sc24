program circle_calc
    implicit none
    real, parameter :: pi = 3.14159265359
    real :: radius, area
    
    write(*,*) 'This program calculates the area of a circle.'
    write(*,*) 'Enter the radius:'
    read(*,*) radius
    
    area = pi * radius * radius
    
    write(*,*) 'Radius:', radius
    write(*,*) 'Area:', area
    
end program circle_calc