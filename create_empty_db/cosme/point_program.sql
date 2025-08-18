CREATE DATABASE [point_program]
CONTAINMENT = NONE
ON  PRIMARY
( NAME = N'point_program', FILENAME = N'D:\rdsdbdata\DATA\point_program.mdf' , SIZE = 10MB , MAXSIZE = UNLIMITED, FILEGROWTH = 5MB)
LOG ON
( NAME = N'point_program_log', FILENAME = N'D:\rdsdbdata\DATA\point_program_log.ldf' , SIZE = 5MB , MAXSIZE = UNLIMITED, FILEGROWTH = 5MB)
COLLATE Japanese_XJIS_140_CI_AS_UTF8
WITH COMPATIBILITY_LEVEL = 100;
GO