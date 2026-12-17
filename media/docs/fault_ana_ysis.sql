create table telecoms(
Record_ID int,
Dates date,
Time_Slot varchar(11),	
Region varchar(50),
Circles varchar(50),
Site_ID varchar(20),
Site_Name varchar(100),
Vendor varchar(50),
Technology varchar(10),
Total_Traffic_GB NUMERIC(10,3),
Peak_Traffic_GB	NUMERIC(10,3),
Capacity_Utilization_Pct NUMERIC(12,3),
Network_Availability_Pct NUMERIC(12,3),
Call_Drop_Rate_Pct NUMERIC(10,3),
Call_Setup_Success_Rate_Pct NUMERIC(10,3),
Data_Throughput_Mbps NUMERIC(10,3),
Latency_Ms	NUMERIC(10,3),
Packet_Loss_Pct	NUMERIC(10,3),
Active_Users	int,
Network_Status varchar(20)
);

select * from telecoms;

--highest user in city
select circles,sum(active_users) as total_user from telecoms
group by 1
order by 2 desc