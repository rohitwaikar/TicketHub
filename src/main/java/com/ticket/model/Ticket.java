package com.ticket.model;

import java.math.BigDecimal;
import java.sql.Timestamp;

public class Ticket {
    private int id;
    private int userId;
    private String eventName;
    private String eventDate;
    private String seatNumber;
    private String ticketType;
    private BigDecimal price;
    private Timestamp bookingDate;

    public Ticket() {}

    public int getId()                          { return id; }
    public void setId(int id)                   { this.id = id; }

    public int getUserId()                      { return userId; }
    public void setUserId(int userId)           { this.userId = userId; }

    public String getEventName()                { return eventName; }
    public void setEventName(String e)          { this.eventName = e; }

    public String getEventDate()                { return eventDate; }
    public void setEventDate(String d)          { this.eventDate = d; }

    public String getSeatNumber()               { return seatNumber; }
    public void setSeatNumber(String s)         { this.seatNumber = s; }

    public String getTicketType()               { return ticketType; }
    public void setTicketType(String t)         { this.ticketType = t; }

    public BigDecimal getPrice()                { return price; }
    public void setPrice(BigDecimal p)          { this.price = p; }

    public Timestamp getBookingDate()           { return bookingDate; }
    public void setBookingDate(Timestamp b)     { this.bookingDate = b; }
}
