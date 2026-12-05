MEMORY
{
	FLASH(RX) : ORIGIN = 0X08000000, LENGTH = 2M
	SRAM(RW) : ORIGIN = 0X200000000, LENGTH = 192K
}
SECTIONS
{
	.text :
	{
		*(.vectors);
		*(.text)
	} > FLASH
	.data :
	{
		*(.data)
	}>SRAM AT>FLASH
	.bss :
	{
		. = ALIGN(1);
		*(.bss);
	} > SRAM
}