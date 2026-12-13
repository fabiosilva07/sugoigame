<table style="border-collapse: collapse">
	<?php for($y=1;$y<201;$y++){ ?>
		<tr>
			<?php for($x=1;$x<201;$x++){ ?>
				<td style="padding: 0px;">
					<img src="Mapa_Oceano/Mapa_<?php echo str_pad($x,2,'0', STR_PAD_LEFT) ?>_<?php echo str_pad($y,2,'0', STR_PAD_LEFT) ?>.jpg" title="<?php echo str_pad($x,2,'0', STR_PAD_LEFT) ?>_<?php echo str_pad($y,2,'0', STR_PAD_LEFT) ?>" width="10px" />
				</td>
			<?php } ?>
		</tr>
	<?php } ?>
</table>