local modules, cache = {}, {}

local function import(name)
	if cache[name] == nil then
		local result = modules[name]()
		cache[name] = result == nil and true or result
	end
	return cache[name]
end

modules["config/themes"] = function()
	local function rgb(hex)
		return Color3.fromHex(hex)
	end

	local KEYS = { "base", "panel", "card", "hi", "line", "edge", "pop", "text", "sub", "accent", "on" }
	local function palette(list)
		local t, i = {}, 0
		for hex in string.gmatch(list, "%x+") do
			i += 1
			t[KEYS[i]] = rgb(hex)
		end
		return t
	end

	local themes = {
		Dark = palette("0b0c0e 121316 17181c 222328 24252a 303138 1d1e23 ececef 85868e ffffff 121316"),
		Light = palette("e6e6ea f4f4f6 ffffff e8e8ec dedee3 cfd0d6 ffffff 17181c 6b6c75 17181c ffffff"),
		Amethyst = palette("110d19 1a1425 221a30 30263f 33294a 453760 261d36 f1ecfa 9d8fb8 a678f0 ffffff"),
		Ocean = palette("081218 0e1a22 132430 1d3340 21394a 2e4d60 172b38 e6f4fa 7fa3b5 3fb6e0 06222e"),
		Green = palette("09100b 101a13 16231a 213327 263a2c 335040 1a2a1f e9f6ec 85a68e 4fd17a 08240f"),
		Amber = palette("140e08 1e150d 291d12 3a2a1a 40301f 58422c 302216 faf0e4 b39a7e f0a040 2a1800"),
	}

	return themes
end

modules["config/icons"] = function()
	return {
		["brush"] = "iVBORw0KGgoAAAANSUhEUgAAAEgAAABICAYAAABV7bNHAAAABmJLR0QA/wD/AP+gvaeTAAADf0lEQVR4nO3bu4tcZRgH4PckMasJXhLsvIuIId5ABYsgiURF06lYiNFGsEsglX+ATbSw8FJYWImKjVEkWHpHC4WIIUZEDUbQSGIuhjWyu4/FmYWg6zpzznvmm13PA9MtH+/vx5nZb858J6LX6/V6vaWqKj3AOGBNRDwUEbdGxFxEfBwRb1dVNV10sEmADfjOP53Gs4Py/p+wCUcXKOds7+Oc0rOOHR7A9H+UM29H6XnHCjswO2Q58FnpmccCFZ4ZoZh5R0rP3jlM4dUG5cD+f1t31ThDdAUXRsSbEbGl4RJ7EseZLLgUXza8cuB7XFQ6RyewEYdalHMcN5TO0Qlsxm8typnGptI5OmG0Pc5CZvFg6RydwE6j7XEWsrN0jnTqPc7ulsXA06WzpFPvcV5LKOd1rCidJxXWqb9QtvUepkrnSYVLsC+hnK+wrnSeVLgePyaUcxiXl86TCneqN3FtncBNpfOkwnacSSjnDLaWzpNKzh4H5rC9dJ40WInnE4qZt6t0pjTqPc4bieW8WDpTGqzHh4nlvIWVpXOlwFX4OrGcD3Bu6VwpcKN6f5JlP9aXzpUCW9X7kyw/4Yqu5i3xxW1q8MpwKiK2VVV1KGm9yYBt+KPllfMn7i6dpTMtS5rDY6UzdK5FSU+Wnr0VXIBH8TI+wh2L/O39g7fLsF4YZ5ZUWIOncPJvoX5PKmmPpboRVP9GdXCRcG1L+gTnjTNTGtyGY0NcAU1LOoiLx5kpDa7EkSHKaVrSz7h6nJnSYIX6Q3hUw5Z0CreMM1MqPN6gnFFKuneceVJhtfY31RctaUnDwy3LWd4lYW9SQRNdUqOD5OoDR79ExOrEWb6oqmriPpCb3u64K3LLiYiQvF6KpgVtzhxi4GgHa7bWtKDbU6eofdvBmq2NXBBWRcTGDmb5tIM1W2tyBV0TebdM581ExLvJa6ZoUtB16VNEvFNV1a8drNtak4KuTZ5BROxOXjNNk4I2JM/wSlVVE/n50wg+T9xB/2C5/OAXEYG1Rrt/vJglcbhp1LfYlojIeDrvWETcU1XVvoS1Jofmjxud7QC6+E9YFi7T7mjcrPqQ1NrSWTqh3SGnvbi5dIbO4IkGpRzHS8u6mIgIPIKZIQqZUT/Y9hzus0xOtS96w0x9AHtXRJw/eM07GREnor5pdjgivomIA1VVne5ozl6v1+v1er1sfwEodMHmQOzEcwAAAABJRU5ErkJggg==",
		["code"] = "iVBORw0KGgoAAAANSUhEUgAAAEgAAABICAYAAABV7bNHAAAABmJLR0QA/wD/AP+gvaeTAAADQElEQVR4nO2bv2oVQRTGz4goJE1SpEqRxhBFA7EWC6ONbXq1ySPoI+gj5AFs9A1UuKkEQcFGsElshIgYBS1UEEJ+FpkLC7n37Exm5uxcmA/SZOd+5+yP/TP77axIU1NTU1NTU1NT06wKmAPmhu6jOgGrwAg49n8jYHXovqoQsAAccFoHwIJVH+esCp1BD0RkecL/l0XknlUTNQO6q2wzO82qBARcFJGbypDPVr1UCUhEboiIdtfatWqkVkB3lG0/ROSDVSPncxv6O8x9EbkkIp9E5Klz7lekzW1l28g5d5yxlp2AqxNuzQcxcxdgETiacHsfa9uPW51Q6wuwXm4PEwSsA4dTdmoU4bOlwAFY8eNGU7YfVgepBw6czILnA712FJ89P2bee05TNkjJF2nfyK6ILKW3IyL6BTr0SFwSkd3Bj6SAI2esoB0DVnp8tjpjp51iRY6kaEXA+UbgRRrYVnyOgMXO2LXA+vaQgCvA19zNAc8Vr7cTxl8u0UeSCsJx6EfE4ym/qwdSKTje+3qP5y3lt8NDKgnH+z9SPP9w8gCr/X44SKXh+BqvFN+XgR72kIzgXAB+K94PI7zsIFnA8XU2e/w3Iv3KQ7KC42s9Ufy/A9Ez/qKQLOH4eu+UGs8SfPNDwniGSmC8keAfOuM/BNZCDE2fcQiMNxJr5HlmpD9GyArH1+yNNzLVCYF0KpapIZPOEW/YCcNTjIh4I7FOvlgGw4s0EfFGQo28F2lvajIbJTLeOIN/uelKaUicMd6I8C8/lysJiYR4I8DbbqJbChKJ8Ybia/oUMC6aHRIZ4o0JnvZwOsWzQSJjvNHxHA5Op4kskMgfbwwPp9NMMiQyxhtVwek0lQSJTPFGlXA6zZ3pxSGZ4g1qfnHYaTL6GYdM8Qa1v3ruNBoVI5Ah3mCAWCZJAZC6gPaUcTuB9cyWv2RTD6SRH7Oi7BRExBvM0gKqsehZgkfGeAOjJXhZF3E65z4C12T6wkptceZ759zPiFr7PbVmSxSON0rJMpPeEH2ZXn35s9gC2lS2/RWRN1aNxMgSkDYBfO2c+2fWSYQsAe0r216YdVGrqOQDuapF+8QyTLSPdJuampqampqammZd/wGZfp0Jdf2+QgAAAABJRU5ErkJggg==",
		["document"] = "iVBORw0KGgoAAAANSUhEUgAAAEgAAABICAYAAABV7bNHAAAABmJLR0QA/wD/AP+gvaeTAAACAklEQVR4nO3YMW4UMRiG4c8ICTgCzQrRIirEASgRnIAb0HOAKTkCF4BrcAGERELKBIlLwKZ5KcYIVmT3X5sZjyf53jax599HniheyTnnnLtxAfeAN8Bn4JL5G5b+zEcHbICzBijrQ2I8OUvgrAOJ8bVaumFph70x/s1p1bcDPxuWtrgyYNsIB+ABa0NqBANAft4GOD/wa2+XNtmpkQ0wAuVnrgepkQ3wByg/dx1IjWyAXaD87P6RGtkA/wLl5/eN1MgGuBooz9AvUiMbYD9QnqNPpEY2wGGgPEt/SI1sgBgoz9MXUiMb4DigPFM/SI1sgOOB8lx9IDWyAcqA8myTI6WKIYoHry2lVDPfRtJHSQ+n2PNW6QC9l1L6LumZpIsp9rt2QNK0SLf/f5z5avk67+tanqApM1CQgYIMFGSgIAMFGSjIQFNXcNccGs40zHUB9gkKMlCQgYIMFDTnbf4lcH/G/f/uyVwbd/2N4hzd+G8Up85AQQYKMlCQgabOdzG3k4GCDBRkoCDfxYJ8FwvyKxZkoCADBRkoyEBBNUCXk0/Rrh+lC2qAzirW9NJp6YIaoPcVa3rpQ+mCmn8U70r6JOlR6dqFO5X0NKW0LVlUfIJSSj8lPZf0tXTtgp1IelGKI1WcoN/lk/Ra0itJjyXdqd1rpraSvmh8rd7V4DjnnHPr7hfKXZgyE9PBTgAAAABJRU5ErkJggg==",
		["drop"] = "iVBORw0KGgoAAAANSUhEUgAAAEgAAABICAYAAABV7bNHAAAABmJLR0QA/wD/AP+gvaeTAAADIElEQVR4nO2cS2+NURSG34XEpRGMdC6kEgNHq6hLf0En/Ap/BBMRYSTCXGIsxASJRNxat4EyFlFtqbgfj8F3GomQz/nW+vZuYz/js96u9ZydnG+f7n2kQqFQKBSWK5bjjwKrJY1LOiSpI2mrpEFJ63svWZD0StILSQ8k3ZR008y+pO82IcAocBF4T/+8Ay4Au3PPEQ4wAlxvIOVvXAOGc8/lBhgAzgDdQDmLdIHTwLrcczYCGAKetSDmd54C23LP2xfAAWA2gZxF3gL7c8/9T/TkLCSUs8gCMBY9T+jHPDAk6bakTZG5fTAraZ+ZPY8KDBMEDEi6K2l7VGZDnkgaNbNPEWErIkJ6nFB+OZK0Q9KxqLCQFQSMSLqjWOEeupJGzGzSGxQ10InArAhWSjoeEeReQcCoqtXTvAmzP/YB4MmVNGxmDzwBEe/60YCMtnD35lpBVLvyN/q1C2/WRHsraF7SZjP72jTAu4LG5ZTTMhsluZ6wvYIOOetTMO4p9grqOOtTsMtT7BW01VmfAlePXkGDzvoUuHr0Chpw1qfA9SHiFbSUnp7/xkpP8XIYMCtFUA1FUA1FUA1FUA2rcjcghWxKW6OsoBqKoBqKoBqKoBqKoBqKoBqKoBqKoBqKoBqKoBqKoBq8gn6EdNEuXU+xV9AHZ30KFjzFXkGvnPUpcPXoFfTSWZ+CaU+xV5DraEkiHnqKvYJuOOtT4Oox4vjLa0kbPDktMqfq+Mu3pgGuFdS7fXPZk9EylzxypJgjeMOS7nlzWqLjPcjpfpI2s/uSrnlzWuBKxCnXqGPAHVWHyF3/Bw+kq+oA55Q3KGQvZmYPJZ2NyAridIQcKfYqwjpVx4F3RGU25JGkPWb2OSIsbDdvZh8lHVF1oSQXM5IOR8mRgr/u6N2ymVCeTewHSRNmtvS3P8AY1SW3VMwAe3PP3RfANuBxAjlTwJbc8zYCWAucAr63IOY7cBJYk3tON0AHuBoo5wqwM/dc4QC7gPPAfAMpc8A5qofSZOT8aYqDqq4y7NSvn6bY2HvJvKpvAqclTar6aYpbnksphUKhUCj8f/wEGPK6Du9Wi4IAAAAASUVORK5CYII=",
		["home"] = "iVBORw0KGgoAAAANSUhEUgAAAEgAAABICAYAAABV7bNHAAAABmJLR0QA/wD/AP+gvaeTAAABn0lEQVR4nO3YMUoDURSF4fNEECxT2KVxB6ncgnY2glW2YOkW3IKtYGdvpwg2adyBjXaCYCPY6G8VIka9M8nLvDdyvjph3vwM3DsjmZmZmZnVDNgAToEzYLP0eaoCDIEJM3fAdulzVQHYA56Z9wLslz5fMUACjoH3H+JMfQAnwFrp83YKGACXf4T57grYKn3uTgAj4L5FnKkHYKf0+VcKGAOvC8SZegOOSt9HdsxGeC7/ZxVgfoTn0v9VgN9HeC79XAVoNsJz6dcqQPsRnkv9qwCLj/Bc6l0FWH6E51LXKkD+EZ5L+VWA1Y3wXMqtAqx+hOfS7SpAtyM8l4VXgdQyzkDSuaTdtheqxLWkw5TSU9M/NA4EjCRdSOr3ei89SjpIKU2a/LjRIweMJd2q/3EkaSjphoarQKMnCGCpI1UqpRTefz/eXwpyoIADBRwo4EABBwo4UMCBAg4UcKCAAwUcKOBAAQcKrJe6cJNPDV+V+uTiJyjgQAEHCjhQwIECDhRwoIADBRwo4EABBwo4UMCBAg4UcKCAAwUcyMzMzMxsEZ/WIg8lZ1ypTgAAAABJRU5ErkJggg==",
		["list"] = "iVBORw0KGgoAAAANSUhEUgAAAEgAAABICAYAAABV7bNHAAAABmJLR0QA/wD/AP+gvaeTAAAAiklEQVR4nO3YMQ6EMAwAQXL//3NoKQ4tFCBAM3VkWVtZWRYAAADuNo48mnPOU0PH+Dv37Jyr7e259btjkTcTKAgUBAoCBYGCQEGgIFAQKAgEAJ/lRzG4g4JAQaAgUBAoCBQECgIFgYJAQSAA+Cw/isEdFAQKAgWBgkBBoCBQECgIFAQKAgEAAPA4K4e4GEZ6zKEKAAAAAElFTkSuQmCC",
		["run"] = "iVBORw0KGgoAAAANSUhEUgAAAEgAAABICAYAAABV7bNHAAAABmJLR0QA/wD/AP+gvaeTAAAEa0lEQVR4nO2bTWhcVRTH/8eJotFiKq20NYoLgxY3pbgoQmlpF24sLroQpeje+rVQlyq1giiIxqoUXEhRzKoUK1glpIIgQsGdGxHamkSbVqitaaVpmp+Ld4eG6czc+yb3vfuSeT8YmDDn3HPuf+7HufdNpJqampp0WOoE8gAMSrrP/XnazP5LmU9lAHYC3wNzXGcO+A7YkTq/ZAADwCf4OQAMpM63dICPA8RpMpo631IBtucQp8nO1HmXBtmak5djsfOo5C4G3C7pvKSbc7rOSVptZpdj5XJTrIYiM6z84kjSLc43GlUViES+N1BVgaYkXe3Bb875RqOSArk15HgPrhN9U10D23rYxfqrqiarkEP5IHW+pUN21PgoRBygkTrfZJBV1ceAK4tEuQJ8C2wrMnYlC8VOALfp+nXHH32zINf0CGDAamBZjfTCANYCu4C3gePAv269OQe8kjq/UgEawCbgOeAQ8FvAbvVq2XmWNnSBtZK2uNejkh6RdEfOZi5LesjMJiOnlw5gBBgHFgJGSAhfpO5TNIA1wHQkYZosAFtS9y0KwFhkcZr8zHLf2YDdBYnTZE8Z/SjkWwDWSPpV0t1FtO+YkvRgzOvVdhR1H3RA4eLMSjrTQ4xhSa/14JeWwKn1FVn9swm4lbAaqB2XgHtT9zkYsl1rxtOpsRafvR77a57Pj5Kd9u+ngKerUdcg1/knu5iclfSwmf3t7FdJ+l3dp+PTkj6TNBiQwrykaUmnFr1OSjrt3k+a2bWAduJD2NTa3eKzz2N/xNm9GdB2CGnOdMAQcMaTXOvUWg/MdrG/Cmx0toPAZAyFHOWe6YAXPAnNkG39i30OenwOttjviaGM4xxQ3hMdYNSTUOvU2kg2QjoxC6xv8THgpyjyZNxVpkDdRtBYG/sjnuT3dYgzAkxFEKf0ETTUIfFpbpxaWz3Jz5Dtbt1ivQh8DvwAnKL7aGxH6fdKrdcaC+79SItNAzjhSX5vD7EHyOqg7cCzZLteOwHT30yS7ThtaxbgpYBvdxxYFzmnBlW/2waGgYsBAgH8RR8+Rj4cKE6TeeAN+uGJKfBETnEWE33KVQqyNenkEgQCOAs8lrovhQC8v0RxmiwA77CSphywmWwt6cZ+skU5lJUx5QireQ4723Wu46FM0VJjLTvw1zwXgeFF9g2yXcs34pqMl9GP4MIJ2Cppl6Q7A12ektTxyCDpZTP7sE2cHZK+lOSbRkhaZWaXAvMpDuDdHMM/hBN0WWwJn3IbytShU7K+w2Ve5oHNAXEbwFupBQo58j8eOeaomf3iM3J3x59Gjp2bsn8nPSnp9ZJjLokQgb6JGO95M5uN2F7heAUysx8lvRch1n4z+zpCO6VS5Dbf5IKko07oXLhFeLqLyT1m9mfedlcMwIblsIv1NbVAHmqBPNQCeagF8lAL5KEWyEPVBbqgzv/FjPu8UCotkLsMm+jw8UQlLstSQ/tfdJR2J13dZ9WLAIYkPSPpAWW/aTxkZv+kzaqmJoT/AVZTXLndtjGvAAAAAElFTkSuQmCC",
		["save"] = "iVBORw0KGgoAAAANSUhEUgAAAEgAAABICAYAAABV7bNHAAAABmJLR0QA/wD/AP+gvaeTAAACl0lEQVR4nO2aPWtUQRSGn6MBY9DGShQRJCGF2Ag2IoJ2YquFgj9A0MpCixQRFBIQKwP5A4qIvUX8CRZqjJVltFRIo/Ejr0WuIAF3ZnfOvTtezlPdYuac9z47u3tndiEIgiAIgiAIRkXSpKQlSRuqm/lxCVoa950PgaskyxS0Aez3bNwyd81s3qNQriB5NOuYRTO7U1pkl0eSSrktaaG0SJ8FgZOkJMN+SrYeaPhs7UrqgaB2JfVEUHuSeiSoHUk9E+QvqYeCsiW18qBoZll1PSh5QXJy9v05qJgQlCAEJQhBCUJQgok2inb9Vd8msYIShKAEIShBCEoQghKEoAQhKEEISjBuQT+Ap8Al4CjbD64TzfVl4Fkzpm4KDqUG8ULSsYze05JW2ghQs6AFSdmHapJ2SXrgHaJWQY8Kcix7Bsnp2fVv82vASTP7PspkSZPAa2DWI0yNR65zo8oBMLNvwJxjnnTPnEFOK+gTcMTMtkqKSNoNrAMHSwPVtoJWSuUAmNkv4KVDniy6FLTmWOu9Y62BdClow7HWF8daA+lS0JRjrX2OtQbSpaCZSmsNpEtB5yutNZAuBc1KOl1aRNJZYNohTxZdPyje0xB7sJ00c+875knStaBzwM2C+beAM05Z/PDcIEr6KenKCBmuNXPdqFWQJG1JWpS0N6P3lKSHzRxXcu593P+0XweWgOdm9mFHzxm2TxpvAIfaaJ6zFxu3oL/5DHxsrg8DB9pu+L8J6hzP3fzIZzgV8zVnUK4gz514LazmDMoV9LggSK08yRmU+xk0CbwCjpckqohV4JSZbaYGZq2g5iz4AvCuMFgNvAUu5siBzBX0h2YlXQeuAieAPUPHGw+bwBu231bLuXKCIAiCIAiC4J/8BlfQdh64HTrOAAAAAElFTkSuQmCC",
		["search"] = "iVBORw0KGgoAAAANSUhEUgAAAEgAAABICAYAAABV7bNHAAAABmJLR0QA/wD/AP+gvaeTAAAEtElEQVR4nO2bXW8VRQCG323BpMXPaAtoUBJjoKWhFr0yQEgwMdEU9cb/QBpEr40hXhM1asQLL/VGE21EJWjA+AekVMmpFtTU3lkNre0hoR58vJitJcfuzOzZ2Z2S7nN5Zue877w7Z3e+jlRTU1NTs25JyhYANksakjQgaaekPkm9aXFT0u+SZiRNSbqUJEmrbE/RAR4AjgNfA9fwpwmcBY4B22O3IzjAIeA00MoRShYtYBw4GLtdhQEeA74NEEoW54GR2O3MDdALvA3cKDGcFVrAG0BP7HZ7AQwAjQqCaecSsDt2+60ATwELEcJZYR44XEVbc7/mgeclfSRpc86qC5IakmYlzaef3SNph6RBSXfm/L7rkl5IkuR0znrlkfac5Rx3+kfgFeBRoMvyvV3ACPAqMJ3j+69X1ZOcAIP4/6wuAE8DnfTQLmAUmPDUmgd2ldHmPKZ78XsgLwJjWHpLDs1uzICx6aH7AzHfbsBbHiangYEStIeAKx76r4fW9jW4D/c4ZwK4r0QP/cCkw0OLGINJ3CPkaaCvAh/9uHvS+bJ9tJs65DC0BAxW6GcI9zPpQFV+BHzmMDNWmZlVTy86PI1XZeR+7LPy7wjwturAVzf2IcDfwLYqjBx33KlnSjeR7W3U4e1YFSa+shj4iQ4GgQG9JcBli7+zobTW/Ilglkn3W+p9kCQJoUzkJdX+0HLJfmBTCK2sZ8gera4br8WXIcQL8rmlbIvMBLgwWQHZRsR/SZoMIV6Qi5IWLeWlBrTTUqeRJMk/IcSLkHqYslzyUAidrIBs04bfQggHYtZSFmTqkxXQFkudhRDCgZi3lN0eQqCTgV6013tOgrxlswJqWurcFUI4EHdbymxt8CYroD8sdR4MIRyIHZayuRACWQH9aqkzSIQ5WDtAt+yv8pkQOlkNtb0+75A0HEK8IMOyP4gbIUSyAmpIumapNxpCvCBHLGVN2W9ycTCnLLKYjjxZ7cK+uljuZDXljKXsEUnRljtkevDDlvIvSncAbMcsPmVxIX1QVgpmweyixdcysLUqM+MWI1DFwtT/Pb3k8PRplWYOOsw0gT0V+tmL+8SabR2rFFPfOAxdAfor8LEV+MXh5VzZPtYytg/3kbrJMkMCtgHfOzzE2ThMDb7pMAemJw2VoL0Xd88BOBlaO4/JHszJLhdNzIGDUIcXXsbvlOwcsY/mAbsxR018mACOdBIUZhD4HO69+HZOEXHwumL+ScyhJV8uAycwp2Azx0yY3vI48Brwc85gSg2pkwNOz0r6WNJtOasuycyPZiX9mX52r1aP4NlWMfPwnqSxmNtSAg4DVwvc6bJZFz+3Xfg9uEMz53ndugipB3O4O8RfD1y0gJOp5inPOvFDSoMaAc6VFAyYP8UM36SXcKuFJEnAAcwE17YK4Msy8AnwRIbWrRmS9N+8aQyz6LaUI5RF4AxwFI+pSxUhVfGHuk0ye/0DMtvBfVrdOlqQ2X2YkVnmnUqS5EbO708kvSvpqMfl8YcAMUh70juePel91sGuTOXUIXlQh+RBHZIHdUgekG8IEHMLKx6ePelEbJ9RcYS0scNZISOkOpybaQupDmct0pA25gO5pqampmYD8i+jufi6uORDLAAAAABJRU5ErkJggg==",
		["settings"] = "iVBORw0KGgoAAAANSUhEUgAAAEgAAABICAYAAABV7bNHAAAABmJLR0QA/wD/AP+gvaeTAAAE6ElEQVR4nO2cy28VZRiHfy9YLGq8lYKgpSuR4gXv/wFuXODGmmBkbVwZg7Vq2IC3GJTEP8CYGEVrDGXhSkgwLr21lktMZINI6wWMtF4ihcfFNzXN6Tln5rvMmVMzz3I672V+5/tm5nu/dyrV1NTU1HQtVnUCwAOSHpG0puFPM5I+MLOTnc+qSwB2APO05k9gW9V5VgYw3UacBb6vOs9KANYWEGeBxunXMVZUFVjSFR7n9pSWRQ5VCrQsqAXKIUogoBd4GTgJTAG7gcqmA9AD7AV+BGaAfUBvVcmsBj5tckP9BLgyx3YIeN7jJj0KbM7x2QMcbGL7GXBN2qvPoY04LUXCPbVGgeMewjRyDBgB+guK03mRMnEOF7iYcWAVsA54C/gjQphG5oD9ONFXZbHyOEwnphvwhseFTAK/eV9+cc4DEx7nv+R7vd5rMWBG0jpfuy7hhJnd7mMQ8hS7FGDTLcz7GoQI9HaATbfwoa9ByBTrkfSRpO2+thVzSNKjZnbRx8h7BGUBhrOAy4VDkoZ9xYmC4o/XqhkHVoVeZ1RFMQv8haS7YvyUyKSkB83sn1AHsYvVGyRtjPRRJgOSro1x4FOTacYLkq6P9HFZ7pf+StK57NgaSfdK2qq4H/FGSaOSdsUkGATuNT9m+XABt/K+pU2MAVy1YDYizhxVVCRxC89QjgA3e8QaAI5GxBspU4tWSYeuyt8DvKc2bsV+IDDmVBkatEt2KDDRIyHiLIrbQ/hI2hQSMzdZ4DotvVE+HBBrVtJOM/NeDy1gZheBJySdkORb3xkG3m849reZnQ1KBngIOBX4azVjb1AizXN7JWFe08AO3wS24HY1U3GJNk+rAIE2Zj5TMQ/c3yxWq3eMxyStTnVBkibM7EwqZ2Z2WlLKG+9Kuf6AJbQS6KaEwSXpm8T+JOnrxP76mx3s1L7YTyX4nCnB5xLqjcMcOiVQ6ikrSetL8LmEVgL9mjjOPYn9SW4xm5LpZgdbCXRQaYvzW4GBVM6AQUl3pvIn6S+1qFc3FcjMvpS0U+luhCskPZnIlyQ9pXTtg6ckbW/V6pcbBNggqXFH8nFJezwTmZO0xcx+8LRrzGdQbqlxlafpM5LeaTh22cx+j8mnKcDmwDfWo0R0f+Dq4J8Hxr41pQZFkj0WmOiBEJEyccYCY06WoUFews8FJgtuJBW+aQODhI8cgEpKrv3ElVzngFeBlkX/TJjXIuPMElFyjd322S/p6RgfckX7Kbm11c/ZsbWS7pN7lMc+rfaZ2bOhxrEC9Un6TlJfjJ8SOS/pNjMLfvGNXWrMSkpWxiiB05IuxDgIFgi3qzomt3fVrdwtaYxObz0vEme5dHgsNC94b0HX7S85hEyxUS0/cSSX825fo5ARNCXpDl+7LuGsmRXe0ZXCRlBsw0OVrPQ1CBHoY49zJ+XeRcrinKQJj/PfLSuR/8B9n+HTSN4PvJktLVIxC7wO9OHXSJ5yK6utSCGfIvTjPiOYihDmW2AX7g1+se8inyJc3RFxCohU5GOWTfhVA0bIqee0Eanz4ixKqhf3ydEMcAbYQ8FaD7DeQ6ANBX32AC/iRtpxXINWNZ9DxVKGQGVQbxzmUAuUQ5UC+ayJgpuuljUUa9AK6wD7PwBso32j1jy+3V+J6YZ/bjIk17DV2Izwi6TxbJe3pqampqZmKf8CPMFkNeJNM00AAAAASUVORK5CYII=",
		["sliders"] = "iVBORw0KGgoAAAANSUhEUgAAAEgAAABICAYAAABV7bNHAAAABmJLR0QA/wD/AP+gvaeTAAAApUlEQVR4nO3aQQqDMBRAQVN6/yunR3hatEY6s85CH4FPNNsGAADAr427H+BMc85Za8YYh9759f3j/AeBgkBBoCBQeO9ZtGc6XO3o9DmLHRQECgIFgYJAYdcUu2uCrMAOCgIFgYJAQSAAAACWc/hL4RU3KFbmNB8ECgIFgYJAYdd/sSs85caIHRQECgIFgYJA4bYp9pTzmh0UBAoCBYGCQAAAACznAy64EFfHOvK9AAAAAElFTkSuQmCC",
		["target"] = "iVBORw0KGgoAAAANSUhEUgAAAEgAAABICAYAAABV7bNHAAAABmJLR0QA/wD/AP+gvaeTAAAFYklEQVR4nO2c7YtVRRzHv7MuummKlUJlvaoNowwkyFKUdSvTfCpB602+qSwC6b8RhHpTqbuZZvUu1geCNhckzNXKyDbTiNVAIR+22PXTizlbuJ4zM+fcO3dOdD9w39yZ8/1958c9M3Nm5lypRgAzgZmpfdQOoBsYAG5knwGgO7WvWgDMBc5zK+eBuan9daQ2IOkVSQtyvl+QlSWlDgl6uGJZS6hDgqZVLGsJdUhQrWknyEM7QR7aCfJgWh0Q6JL0lKSVkhZJ6pFUNN+5LOmIpBOSDks6aowZi++yxQCdwFqgH7iWMykM5RrQl2l1pm5XwwDTga3ADw0kpYgR4G3gttTtrATwInA2QmKm8jOwMXV7gwHmA5+2IDFTOQDMS91+J8AK8h88W8U5YFnqPOSCvaWuJ0zOJH8CL6XOx00AbwATJRvyG7Ab+NJRZxDYA4yW1J4AtqXOiyQJeLlEcsazBvcCHdn1Ox31d2Z1OoBnsUP8eIkkbU6dnBXYn3QI/cADORo7HNfsyKnfDewLjDlGqj4JO1r9GmByFFjj0NnuuHa747r1wMWA+OdIMboBnwWYGwLu8ehUXnIFFgDHAnwcaG7rPQCbAkwdBG4P1Ku8aA/MBg4H+NnQWKsDAbqAXzxmhkKTM0W70rZPliTfL2kEmFFWuzTAWx4jo8C90Y3c6utu7NTBxeuxTXQCP3lMPB/VhNvfeo+3M0C8dW5gncdAf7Tg4R73ezyujhn8Q0fgcWqwGwo8iHsyuStW4C7cz1p7ogSuAHZSWsQVSnTWZdakl0rqcpS/U0IrNu86ymZJWhIqVGbZssdRNiq7ZlwJwEhaLOkRSUg6Jem4MYaKkgclXZQ0v6C8V9IXFbXzwS5IFbG7Ad2lwHCO5gngyQZ0XbfZ/lCdf3Y1sNP6rZIWKn/Ld4uKdx8GJZ2UNCHpe0nvGWMuBzRiuaTPVXzrjkl62hgzGKA11f8i2d2TPC5J2pvzfb5/7FS/mSuB5/GMaIABvg3QOom9BV1acf1jn32azYCnUY+X0Frs0YrmvwOYJdtpNZveTLuIhSW0CuvG9p9y67nMCFV1NGuYDmPMVUmHImgfyrSLOF1Cq7BuS/yTrpM+FaA1TMJOOvUwv0zSgIqH+euSeo0xRwO04g3zIeCeKFZ+DgOWAMdzNL8GnmhAd6/D775QnTKPGt9IKtoD7wU6jDE3SuhJkowxQ9hh/DFJj2ZfD0sarvqogV3z6XFUOVFF1xd0pee+fabpQSsCPOfxujxG0C7cZ3v6mh60IrjXrf4ApscK3OcIPA48FCVwOY/duBfM3o8ZfK0jMMBH0YKHe/zE43FVzOCd2IVvF+uiGfD72+jx9iMxF+0zE296TFwA8t69iO3rPvxb0a+1wsgM7Caci2PA7AraVTcO52DnTS7OEKtzzjG0wWMG7HZwUJJobOt5DnAkwM/axlpdEuDjAFPH8NxuNHZ44X78vxxIMXgAd+HfowfbJxV23FQ//vIC8HtA/LPAnXGy4AFYhj2kFMJ+cuZJlD9AtRD/UD7JdRpY+G8KwGbKHcHrB1aRDbeEHcGbBqzGzpDLxNqUNDmTANtKGJ/kQpasQUedr7KkhJwkm5qcV1Pn5SawfUIdjgGPAVtS5yMXbJ8U0nHH4iyp+xwfwDzCpgDNZh+pRqsqYCeTIy1IzBkSPv81BP++DnU6QmJGsK9DuU6c/DfADtNrgF3A1QaScgX4ADvkt+SV8RSvZM6QPZ/TK7vzsFLSHQXVL8keqxmWPdIyZIz5qxU+awMBE8WUtN969tBOkId2gjy0E+ShDgmaqFjWEuqQoO8qlv0/oOZ/0VULaP/JWxjU8G8C/wZ1kYwnsdFCegAAAABJRU5ErkJggg==",
	}
end

modules["core/library"] = function()
	local themes = import("config/themes")
	local icons = import("config/icons")

	local Velo = { Flags = {}, Version = "1.2.0" }

	Velo.Themes = themes
	Velo.AssetsURL = "https://raw.githubusercontent.com/devertical11-hub/VeloUi/main/assets/"
	Velo.Icons = icons

	return Velo
end

modules["core/theme"] = function()
	local Velo = import("core/library")

	local theme = table.clone(Velo.Themes.Dark)
	local painted = {}
	local refreshers = {}

	local function paint(obj, map)
		if not painted[obj] then
			painted[obj] = {}
			obj.Destroying:Connect(function()
				painted[obj] = nil
			end)
		end
		for prop, key in pairs(map) do
			painted[obj][prop] = key
			obj[prop] = theme[key]
		end
	end

	return { theme = theme, painted = painted, refreshers = refreshers, paint = paint }
end

modules["assets/font"] = function()
	local family = "rbxassetid://12187365364"

	local function useFont(obj, font)
		local weight = font == Enum.Font.GothamBold and Enum.FontWeight.Bold or Enum.FontWeight.Medium
		obj.FontFace = Font.new(family, weight)
	end

	return { use = useFont }
end

modules["util/create"] = function()
	local painter = import("core/theme")
	local font = import("assets/font")

	local function new(class, props, parent)
		local obj = Instance.new(class)
		if obj:IsA("GuiObject") then
			obj.BorderSizePixel = 0
		end
		if class == "TextButton" then
			obj.AutoButtonColor = false
			obj.Text = ""
		end
		local colors = props.Theme
		props.Theme = nil
		for k, v in pairs(props) do
			obj[k] = v
		end
		if colors then
			painter.paint(obj, colors)
		end
		if props.Font then
			font.use(obj, props.Font)
		end
		obj.Parent = parent
		return obj
	end

	return new
end

modules["util/layout"] = function()
	local new = import("util/create")

	local function list(obj, gap, horizontal, align)
		return new("UIListLayout", {
			Padding = UDim.new(0, gap or 0),
			SortOrder = Enum.SortOrder.LayoutOrder,
			FillDirection = horizontal and Enum.FillDirection.Horizontal or Enum.FillDirection.Vertical,
			HorizontalAlignment = align or Enum.HorizontalAlignment.Left,
			VerticalAlignment = horizontal and Enum.VerticalAlignment.Center or Enum.VerticalAlignment.Top,
		}, obj)
	end

	return list
end

modules["core/connections"] = function()
	local connections = {}

	local function connect(signal, fn)
		local c = signal:Connect(fn)
		table.insert(connections, c)
		return c
	end

	return { list = connections, connect = connect }
end

modules["core/screen"] = function()
	local new = import("util/create")
	local list = import("util/layout")
	local connections = import("core/connections")

	local Players = game:GetService("Players")

	local screen = { scale = 1 }

	function screen.ensure()
		if screen.gui then
			return
		end
		local parent = gethui and gethui() or Players.LocalPlayer:WaitForChild("PlayerGui")
		-- A UI left over from an earlier run would draw its notifications over this one.
		for _, old in ipairs(parent:GetChildren()) do
			if old.Name == "Velo" and old:IsA("ScreenGui") then
				old:Destroy()
			end
		end
		screen.gui = new("ScreenGui", {
			Name = "Velo",
			ResetOnSpawn = false,
			IgnoreGuiInset = true,
			ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
			DisplayOrder = 100,
		}, parent)
		screen.gui.Destroying:Connect(function()
			for _, c in ipairs(connections.list) do
				c:Disconnect()
			end
			table.clear(connections.list)
		end)
		screen.overlay = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 10 }, screen.gui)
		screen.toasts = new("Frame", {
			AnchorPoint = Vector2.new(1, 1),
			Position = UDim2.new(1, -16, 1, -16),
			Size = UDim2.new(0, 300, 1, -32),
			BackgroundTransparency = 1,
			ZIndex = 30,
		}, screen.gui)
		screen.toastScale = new("UIScale", {}, screen.toasts)
		list(screen.toasts, 8).VerticalAlignment = Enum.VerticalAlignment.Bottom
	end

	return screen
end

modules["util/tween"] = function()
	local TweenService = game:GetService("TweenService")

	local function tween(obj, props, time, style, direction)
		local t = TweenService:Create(
			obj,
			TweenInfo.new(time or 0.22, style or Enum.EasingStyle.Quint, direction or Enum.EasingDirection.Out),
			props
		)
		t:Play()
		return t
	end

	return tween
end

modules["util/groupFade"] = function()
	local tween = import("util/tween")

	local function groupFade(group, shown, time, edge)
		local direction = shown and Enum.EasingDirection.Out or Enum.EasingDirection.In
		tween(group, { GroupTransparency = shown and 0 or 1 }, time, Enum.EasingStyle.Sine, direction)
		local stroke = group:FindFirstChildOfClass("UIStroke")
		if stroke then
			tween(stroke, { Transparency = shown and (edge or 0) or 1 }, time, Enum.EasingStyle.Sine, direction)
		end
	end

	return groupFade
end

modules["util/decorate"] = function()
	local new = import("util/create")

	local function corner(obj, radius)
		new("UICorner", { CornerRadius = UDim.new(0, radius or 10) }, obj)
	end

	local function stroke(obj, key)
		new("UIStroke", { Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Theme = { Color = key or "line" } }, obj)
	end

	local function pad(obj, x, y)
		new("UIPadding", {
			PaddingLeft = UDim.new(0, x),
			PaddingRight = UDim.new(0, x),
			PaddingTop = UDim.new(0, y or 0),
			PaddingBottom = UDim.new(0, y or 0),
		}, obj)
	end

	return { corner = corner, stroke = stroke, pad = pad }
end

modules["components/label"] = function()
	local new = import("util/create")

	local function label(parent, text, size, key, props)
		local p = {
			BackgroundTransparency = 1,
			Text = text,
			TextSize = size or 14,
			Font = Enum.Font.GothamMedium,
			TextXAlignment = Enum.TextXAlignment.Left,
			Size = UDim2.new(1, 0, 0, (size or 14) + 6),
			Theme = { TextColor3 = key or "text" },
		}
		for k, v in pairs(props or {}) do
			p[k] = v
		end
		return new("TextLabel", p, parent)
	end

	return label
end

modules["components/card"] = function()
	local screen = import("core/screen")
	local new = import("util/create")
	local decorate = import("util/decorate")
	local list = import("util/layout")
	local label = import("components/label")

	local corner, pad = decorate.corner, decorate.pad

	local BELL = "rbxassetid://10709775704"
	local EDGE = 0.88

	-- The height is set from the list contents, because nested AutomaticSize can report a stale size.
	local function card(parent, title, content, resized)
		local frame = new("CanvasGroup", {
			Size = UDim2.new(1, 0, 0, 48),
			BackgroundTransparency = 0.3,
			GroupTransparency = 1,
			Theme = { BackgroundColor3 = "pop" },
		}, parent)
		corner(frame, 14)
		new("UIStroke", { Thickness = 1, Transparency = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Theme = { Color = "text" } }, frame)
		pad(frame, 16, 14)
		new("ImageLabel", { Size = UDim2.fromOffset(20, 20), BackgroundTransparency = 1, Image = BELL, Theme = { ImageColor3 = "accent" } }, frame)
		local body = new("Frame", { Position = UDim2.fromOffset(32, 0), Size = UDim2.new(1, -32, 1, 0), BackgroundTransparency = 1 }, frame)
		local layout = list(body, 6)
		label(body, title, 14, "text", { Font = Enum.Font.GothamBold })
		if content and content ~= "" then
			label(body, content, 13, "sub", { TextWrapped = true, AutomaticSize = Enum.AutomaticSize.Y })
		end
		local function fit()
			local height = math.ceil(layout.AbsoluteContentSize.Y / screen.toastScale.Scale) + 28
			frame.Size = UDim2.new(frame.Size.X.Scale, frame.Size.X.Offset, 0, height)
			if resized then
				resized(height)
			end
		end
		layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(fit)
		fit()
		return frame, body
	end

	return { create = card, edge = EDGE }
end

modules["components/button"] = function()
	local new = import("util/create")
	local tween = import("util/tween")
	local decorate = import("util/decorate")

	local corner = decorate.corner

	local function animateButton(button)
		local prop = button.BackgroundTransparency == 1 and "TextTransparency" or "BackgroundTransparency"
		local function fadeTo(value, time)
			tween(button, { [prop] = value }, time)
		end
		button.MouseEnter:Connect(function()
			fadeTo(0.2, 0.12)
		end)
		button.MouseButton1Down:Connect(function()
			fadeTo(0.4, 0.08)
		end)
		button.MouseButton1Up:Connect(function()
			fadeTo(0.2, 0.12)
		end)
		button.MouseLeave:Connect(function()
			fadeTo(0, 0.15)
		end)
	end

	local function button(parent, text, width, key)
		local b = new("TextButton", {
			Size = UDim2.fromOffset(width or 72, 28),
			Text = text,
			TextSize = 15,
			Font = Enum.Font.GothamMedium,
			Theme = { BackgroundColor3 = key or "hi", TextColor3 = "text" },
		}, parent)
		corner(b, 9)
		animateButton(b)
		return b
	end

	return { create = button, animate = animateButton }
end

modules["util/run"] = function()
	local function run(callback, ...)
		if callback then
			task.spawn(callback, ...)
		end
	end

	return run
end

modules["overlays/notify"] = function()
	local Velo = import("core/library")
	local screen = import("core/screen")
	local new = import("util/create")
	local tween = import("util/tween")
	local groupFade = import("util/groupFade")
	local decorate = import("util/decorate")
	local list = import("util/layout")
	local cards = import("components/card")
	local buttons = import("components/button")
	local run = import("util/run")

	local corner = decorate.corner
	local button = buttons.create

	function Velo:Notify(options)
		screen.ensure()
		local holder = new("Frame", { Size = UDim2.new(1, 0, 0, 48), BackgroundTransparency = 1 }, screen.toasts)
		local card, body = cards.create(holder, options.Title or "Notification", options.Content, function(height)
			holder.Size = UDim2.new(1, 0, 0, height)
		end)
		card.Position = UDim2.fromScale(0.3, 0)

		local closed = false
		local function close()
			if closed or not holder.Parent then
				return
			end
			closed = true
			groupFade(card, false, 0.22)
			tween(card, { Position = UDim2.fromScale(0.3, 0) }, 0.25)
			task.delay(0.26, function()
				holder:Destroy()
			end)
		end

		if options.Actions then
			local row = new("Frame", { Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1 }, body)
			list(row, 6, true)
			for _, action in ipairs(options.Actions) do
				button(row, action.Name, 76).MouseButton1Click:Connect(function()
					close()
					run(action.Callback)
				end)
			end
		end

		local duration = options.Duration or 4
		local track = new("Frame", { Size = UDim2.new(1, 0, 0, 2), BackgroundTransparency = 0.9, Theme = { BackgroundColor3 = "text" } }, body)
		corner(track, 1)
		local timer = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 0.4, Theme = { BackgroundColor3 = "accent" } }, track)
		corner(timer, 1)
		tween(timer, { Size = UDim2.fromScale(0, 1) }, duration, Enum.EasingStyle.Linear)

		groupFade(card, true, 0.25, cards.edge)
		tween(card, { Position = UDim2.fromScale(0, 0) }, 0.35)
		task.delay(duration, close)
	end
end

modules["overlays/dialog"] = function()
	local screen = import("core/screen")
	local new = import("util/create")
	local tween = import("util/tween")
	local groupFade = import("util/groupFade")
	local cards = import("components/card")

	local function dialog(title, note)
		local shade = new("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(), BackgroundTransparency = 1, ZIndex = 20 }, screen.gui)
		local card, body = cards.create(shade, title, note)
		card.AnchorPoint = Vector2.new(0.5, 0.5)
		card.Position = UDim2.new(0.5, 0, 0.5, 16)
		card.Size = UDim2.fromOffset(300, card.Size.Y.Offset)
		new("UIScale", { Scale = screen.toastScale.Scale }, card)
		tween(shade, { BackgroundTransparency = 0.35 })
		groupFade(card, true, 0.25, cards.edge)
		tween(card, { Position = UDim2.fromScale(0.5, 0.5) }, 0.3)
		return body, function()
			tween(shade, { BackgroundTransparency = 1 })
			groupFade(card, false, 0.2)
			tween(card, { Position = UDim2.new(0.5, 0, 0.5, 16) })
			task.delay(0.25, function()
				shade:Destroy()
			end)
		end
	end

	return dialog
end

modules["overlays/loading"] = function()
	local Velo = import("core/library")
	local dialog = import("overlays/dialog")
	local new = import("util/create")
	local tween = import("util/tween")
	local decorate = import("util/decorate")

	local corner = decorate.corner

	local function loadingScreen(title, subtitle)
		local card, close = dialog(title, subtitle)
		local track = new("Frame", { Size = UDim2.new(1, 0, 0, 4), Theme = { BackgroundColor3 = "hi" } }, card)
		corner(track, 2)
		local fill = new("Frame", { Size = UDim2.fromScale(0, 1), Theme = { BackgroundColor3 = "accent" } }, track)
		corner(fill, 2)
		tween(fill, { Size = UDim2.fromScale(1, 1) }, 1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
		task.wait(1.35)
		close()
	end

	function Velo:ShowLoading(title, subtitle)
		task.spawn(loadingScreen, title, subtitle)
	end

	return loadingScreen
end

modules["components/textbox"] = function()
	local new = import("util/create")
	local tween = import("util/tween")
	local decorate = import("util/decorate")

	local corner = decorate.corner

	local function textbox(parent, text, placeholder, width)
		local box = new("TextBox", {
			Size = UDim2.fromOffset(width, 28),
			Text = text,
			PlaceholderText = placeholder or "",
			TextSize = 13,
			Font = Enum.Font.GothamMedium,
			ClearTextOnFocus = false,
			ClipsDescendants = true,
			Theme = { BackgroundColor3 = "hi", TextColor3 = "text", PlaceholderColor3 = "sub" },
		}, parent)
		corner(box, 9)
		local s = new("UIStroke", { Transparency = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Theme = { Color = "accent" } }, box)
		box.Focused:Connect(function()
			tween(s, { Transparency = 0 })
		end)
		box.FocusLost:Connect(function()
			tween(s, { Transparency = 1 })
		end)
		return box
	end

	return textbox
end

modules["util/storage"] = function()
	local memory = {}

	local function readFile(path)
		if isfile and readfile and isfile(path) then
			return readfile(path)
		end
		return memory[path]
	end

	local function writeFile(folder, name, content)
		local path = folder .. "/" .. name
		memory[path] = content
		if writefile then
			pcall(function()
				if isfolder and makefolder and not isfolder(folder) then
					makefolder(folder)
				end
				writefile(path, content)
			end)
		end
	end

	return { read = readFile, write = writeFile }
end

modules["overlays/keySystem"] = function()
	local Velo = import("core/library")
	local dialog = import("overlays/dialog")
	local textbox = import("components/textbox")
	local buttons = import("components/button")
	local storage = import("util/storage")

	local button = buttons.create
	local readFile, writeFile = storage.read, storage.write

	local function keySystem(settings, folder)
		local keys = type(settings.Key) == "table" and settings.Key or { settings.Key }
		if settings.GrabKeyFromSite then
			local fetched = {}
			for _, url in ipairs(keys) do
				local ok, body = pcall(game.HttpGet, game, url)
				if ok then
					table.insert(fetched, (body:gsub("%s+$", "")))
				end
			end
			keys = fetched
		end
		local file = (settings.FileName or "Key") .. ".txt"
		if settings.SaveKey and table.find(keys, readFile(folder .. "/" .. file)) then
			return
		end
		local card, close = dialog(settings.Title or "Key system", settings.Note or "Enter your key.")
		local box = textbox(card, "", "Enter key", 0)
		box.Size = UDim2.new(1, 0, 0, 28)
		local submit = button(card, "Submit")
		submit.Size = UDim2.new(1, 0, 0, 28)
		local passed = Instance.new("BindableEvent")
		submit.MouseButton1Click:Connect(function()
			if table.find(keys, box.Text) then
				if settings.SaveKey then
					writeFile(folder, file, box.Text)
				end
				close()
				passed:Fire()
			else
				Velo:Notify({ Title = "Wrong key", Content = "Please check it and try again." })
			end
		end)
		passed.Event:Wait()
		passed:Destroy()
	end

	function Velo:ShowKeyPrompt(settings)
		task.spawn(keySystem, settings, "Velo")
	end

	return keySystem
end

modules["overlays/discord"] = function()
	local Velo = import("core/library")
	local storage = import("util/storage")

	local readFile, writeFile = storage.read, storage.write

	local function invitePrompt(invite, joined)
		Velo:Notify({
			Title = "Join our Discord",
			Content = "discord.gg/" .. invite,
			Duration = 15,
			Actions = {
				{
					Name = "Copy link",
					Callback = function()
						if setclipboard then
							setclipboard("https://discord.gg/" .. invite)
						end
						if joined then
							joined()
						end
					end,
				},
				{ Name = "Not now" },
			},
		})
	end

	function Velo:ShowDiscordPrompt(invite)
		invitePrompt(invite)
	end

	local function joinPrompt(discord, folder)
		if discord and discord.Enabled then
			local file = "discord_" .. discord.Invite .. ".txt"
			if not (discord.RememberJoins and readFile(folder .. "/" .. file)) then
				invitePrompt(discord.Invite, function()
					writeFile(folder, file, "joined")
				end)
			end
		end
	end

	return joinPrompt
end

modules["window/base"] = function()
	local Window = {}
	Window.__index = Window

	return Window
end

modules["components/popup"] = function()
	local screen = import("core/screen")
	local new = import("util/create")
	local tween = import("util/tween")
	local groupFade = import("util/groupFade")
	local decorate = import("util/decorate")

	local corner, stroke = decorate.corner, decorate.stroke
	local popup

	local function closePopup()
		local p = popup
		if not p then
			return
		end
		popup = nil
		p.catcher:Destroy()
		groupFade(p.frame, false, 0.16)
		tween(p.frame, { Position = p.frame.Position - UDim2.fromOffset(0, 6) }, 0.18)
		task.delay(0.2, function()
			if p.cleanup then
				p.cleanup()
			end
			p.frame:Destroy()
		end)
	end

	local function openPopup(anchor, width, height, build, toRight)
		closePopup()
		local catcher = new("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 1 }, screen.overlay)
		catcher.MouseButton1Click:Connect(closePopup)

		local at = anchor.AbsolutePosition - screen.overlay.AbsolutePosition
		local size, bounds = anchor.AbsoluteSize, screen.overlay.AbsoluteSize
		local x = toRight and at.X + size.X + 10 or at.X + size.X - width * screen.scale
		local y = toRight and at.Y - 10 or at.Y + size.Y + 6
		x = math.clamp(x, 8, math.max(8, bounds.X - width * screen.scale - 8))
		y = math.clamp(y, 8, math.max(8, bounds.Y - height * screen.scale - 8))

		local frame = new("CanvasGroup", {
			Position = UDim2.fromOffset(x - (toRight and 8 or 0), y - (toRight and 0 or 6)),
			Size = UDim2.fromOffset(width, height),
			GroupTransparency = 1,
			ZIndex = 2,
			Active = true,
			Theme = { BackgroundColor3 = "pop" },
		}, screen.overlay)
		corner(frame, 14)
		stroke(frame, "edge")
		frame:FindFirstChildOfClass("UIStroke").Transparency = 1
		new("UIScale", { Scale = screen.scale }, frame)
		local cleanup = build(frame)
		popup = { frame = frame, catcher = catcher, width = width, cleanup = cleanup }
		groupFade(frame, true, 0.18)
		tween(frame, { Position = UDim2.fromOffset(x, y) }, 0.18)
		return catcher
	end

	return { open = openPopup, close = closePopup }
end

modules["components/scroller"] = function()
	local new = import("util/create")

	local function scroller(parent, height)
		return new("ScrollingFrame", {
			Size = UDim2.new(1, 0, 0, height),
			BackgroundTransparency = 1,
			CanvasSize = UDim2.new(),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			ScrollingDirection = Enum.ScrollingDirection.Y,
			ScrollBarThickness = 3,
			Theme = { ScrollBarImageColor3 = "edge" },
		}, parent)
	end

	return scroller
end

modules["elements/container"] = function()
	local Velo = import("core/library")
	local screen = import("core/screen")
	local new = import("util/create")
	local decorate = import("util/decorate")
	local list = import("util/layout")
	local label = import("components/label")
	local buttons = import("components/button")
	local popups = import("components/popup")
	local scroller = import("components/scroller")

	local pad = decorate.pad
	local animateButton = buttons.animate
	local openPopup = popups.open

	local Container = {}
	Container.__index = Container

	local function register(window, element, options)
		if options.Flag then
			Velo.Flags[options.Flag] = element
			window.defaults[options.Flag] = element:Serialize()
		end
	end

	local function changed(window)
		if window.autoSave and not window.loading then
			window:SaveConfiguration()
		end
	end

	function Container:_row(name, height)
		local row = new("Frame", { Size = UDim2.new(1, 0, 0, height or 44), BackgroundTransparency = 1, ClipsDescendants = true }, self:_card())
		row.LayoutOrder = #row.Parent:GetChildren()
		local line = new("Frame", { Size = UDim2.new(1, 0, 0, 1), Theme = { BackgroundColor3 = "line" } }, row)
		local left = new("Frame", { Size = UDim2.new(0.55, 0, 1, 0), BackgroundTransparency = 1 }, row)
		list(left, 6, true)
		local text = label(left, name, 15, "text", { Size = UDim2.new(0, 0, 0, 20), AutomaticSize = Enum.AutomaticSize.X })
		local right = new("Frame", {
			AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.new(1, -5, 0, 0),
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
		}, row)
		list(right, 6, true, Enum.HorizontalAlignment.Right)
		table.insert(self.rows, { frame = row, line = line, name = string.lower(name), height = height or 44 })
		line.Visible = #self.rows > 1
		return row, right, left, text
	end

	local function element(container, options, row, left, text)
		local self = { Name = options.Name, Frame = row }

		function self:SetVisible(visible)
			for _, info in ipairs(container.rows) do
				if info.frame == row then
					info.hidden = not visible
				end
			end
			container.window:_filter()
		end

		function self:AddOptions()
			local sub = setmetatable({ window = container.window, rows = {} }, Container)
			local panel = new("Frame", {
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundTransparency = 1,
				Visible = false,
			}, screen.gui)
			pad(panel, 14, 8)
			list(panel)
			label(panel, options.Name .. " settings", 12, "sub")
			function sub:_card()
				return panel
			end
			local dots = new("TextButton", {
				Size = UDim2.fromOffset(20, 20),
				BackgroundTransparency = 1,
				Text = "•••",
				TextSize = 11,
				Font = Enum.Font.GothamBold,
				Theme = { TextColor3 = "sub" },
			}, left)
			animateButton(dots)
			dots.MouseButton1Click:Connect(function()
				local height = 36
				for _, info in ipairs(sub.rows) do
					height += info.height
				end
				local shown = math.min(height, 320)
				openPopup(dots, 260, shown, function(frame)
					panel.Parent = scroller(frame, shown)
					local holder = panel.Parent
					panel.Visible = true
					return function()
						if panel.Parent == holder then
							panel.Visible = false
							panel.Parent = screen.gui
						end
					end
				end, true)
			end)
			return sub
		end

		return self
	end

	return { Container = Container, element = element, register = register, changed = changed }
end

modules["window/background"] = function()
	local new = import("util/create")
	local decorate = import("util/decorate")
	local Window = import("window/base")
	local iconImage = import("assets/icon")

	local corner = decorate.corner

	local CARD_TRANSPARENCY = 0.2

	local function drawPattern(holder, color)
		local function tinted(props, property)
			if color then
				props[property] = color
			else
				props.Theme = { [property] = "text" }
			end
			return props
		end

		local sheen = new("Frame", tinted({ Size = UDim2.fromScale(1, 1) }, "BackgroundColor3"), holder)
		new("UIGradient", {
			Rotation = 35,
			Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0.85),
				NumberSequenceKeypoint.new(0.5, 1),
				NumberSequenceKeypoint.new(1, 1),
			}),
		}, sheen)

		local function ring(x, y, radius, transparency)
			local circle = new("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromOffset(x, y),
				Size = UDim2.fromOffset(radius * 2, radius * 2),
				BackgroundTransparency = 1,
			}, holder)
			corner(circle, radius)
			new("UIStroke", tinted({ Thickness = 1.5, Transparency = transparency }, "Color"), circle)
		end
		for i = 0, 5 do
			ring(800, 0, 80 + i * 60, 0.3 + i * 0.1)
		end
		for i = 0, 2 do
			ring(184, 600, 60 + i * 50, 0.45 + i * 0.15)
		end

		for column = 0, 10 do
			for row = 0, 6 do
				local dot = new("Frame", tinted({
					Position = UDim2.fromOffset(608 + column * 16, 478 + row * 16),
					Size = UDim2.fromOffset(3, 3),
					BackgroundTransparency = 0.85 - (column + row) * 0.04,
				}, "BackgroundColor3"), holder)
				corner(dot, 2)
			end
		end
	end

	local function redraw(window)
		local holder, settings = window.backdrop, window.background
		for _, child in ipairs(holder:GetChildren()) do
			if child:IsA("GuiObject") then
				child:Destroy()
			end
		end
		local image = settings.image
		if image == nil then
			image = iconImage("background")
		end
		if image then
			new("ImageLabel", {
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				Image = type(image) == "number" and "rbxassetid://" .. image or image,
				ImageColor3 = settings.color or Color3.new(1, 1, 1),
				ScaleType = Enum.ScaleType.Crop,
			}, holder)
		else
			drawPattern(holder, settings.color)
		end
		settings.drawn = true
	end

	local function cardTransparency(window)
		return window.background.enabled and CARD_TRANSPARENCY or 0
	end

	function Window:SetBackgroundTransparency(value)
		self.background.transparency = math.clamp(value, 0, 1)
		self.backdrop.GroupTransparency = self.background.transparency
	end

	function Window:SetBackground(value)
		local settings = self.background
		if type(value) == "table" then
			if value.Image ~= nil then
				settings.image = value.Image or nil
				settings.drawn = false
			end
			if value.Color ~= nil then
				settings.color = value.Color or nil
				settings.drawn = false
			end
			if value.Transparency then
				self:SetBackgroundTransparency(value.Transparency)
			end
			settings.enabled = value.Enabled ~= false
		else
			settings.enabled = value == true
		end
		if settings.enabled and not settings.drawn then
			redraw(self)
		end
		self.backdrop.Visible = settings.enabled
		for _, tab in ipairs(self.tabs) do
			for _, section in ipairs(tab.sections) do
				section.card.BackgroundTransparency = cardTransparency(self)
			end
		end
	end

	return { cardTransparency = cardTransparency }

end

modules["assets/base64"] = function()
	local B64 = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"

	local function decode(data)
		local out, buffer, bits = {}, 0, 0
		for char in string.gmatch(data, "[%w%+/]") do
			buffer = buffer * 64 + string.find(B64, char, 1, true) - 1
			bits += 6
			if bits >= 8 then
				bits -= 8
				table.insert(out, string.char(math.floor(buffer / 2 ^ bits)))
				buffer %= 2 ^ bits
			end
		end
		return table.concat(out)
	end

	return decode
end

modules["assets/cache"] = function()
	local function customAsset(name, getContent)
		if not (getcustomasset and writefile and isfile) then
			return nil
		end
		local ok, result = pcall(function()
			if isfolder and makefolder then
				for _, folder in ipairs({ "Velo", "Velo/assets" }) do
					if not isfolder(folder) then
						makefolder(folder)
					end
				end
			end
			local path = "Velo/assets/" .. name
			if not isfile(path) then
				writefile(path, getContent())
			end
			return getcustomasset(path)
		end)
		return ok and result or nil
	end

	return customAsset
end

modules["assets/icon"] = function()
	local Velo = import("core/library")
	local decode = import("assets/base64")
	local customAsset = import("assets/cache")

	local function iconImage(icon)
		if type(icon) == "number" then
			return "rbxassetid://" .. icon
		end
		local data = Velo.Icons[icon]
		if not data then
			return icon or ""
		end
		if string.sub(data, 1, 3) == "rbx" then
			return data
		end
		local extension = icon == "background" and ".webp" or ".png"
		return customAsset(icon .. extension, function()
			return decode(data)
		end) or ""
	end

	return iconImage

end

modules["elements/button"] = function()
	local base = import("elements/container")
	local painter = import("core/theme")
	local new = import("util/create")
	local tween = import("util/tween")
	local label = import("components/label")
	local buttons = import("components/button")
	local run = import("util/run")

	local Container, element = base.Container, base.element
	local theme = painter.theme
	local button = buttons.create

	function Container:CreateButton(options)
		local row, right, left, text = self:_row(options.Name)
		local self_ = element(self, options, row, left, text)
		if options.Arrow then
			local hit = new("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 3 }, row)
			local slot = new("Frame", { Size = UDim2.fromOffset(16, 28), BackgroundTransparency = 1 }, right)
			local arrow = label(slot, "›", 20, "sub", { Size = UDim2.fromScale(1, 1) })
			hit.MouseEnter:Connect(function()
				tween(arrow, { Position = UDim2.fromOffset(4, 0), TextColor3 = theme.text }, 0.15)
			end)
			hit.MouseLeave:Connect(function()
				tween(arrow, { Position = UDim2.new(), TextColor3 = theme.sub }, 0.15)
			end)
			hit.MouseButton1Click:Connect(function()
				run(options.Callback)
			end)
			return self_
		end
		local b = button(right, options.Text or "Run", 72)
		b.MouseButton1Click:Connect(function()
			run(options.Callback)
		end)
		return self_
	end
end

modules["components/checkmark"] = function()
	local new = import("util/create")
	local tween = import("util/tween")
	local decorate = import("util/decorate")

	local corner = decorate.corner

	local function line(parent, x1, y1, x2, y2, key)
		local dx, dy = x2 - x1, y2 - y1
		local length = math.sqrt(dx * dx + dy * dy)
		local bar = new("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromOffset(x1, y1),
			Size = UDim2.fromOffset(0, 2),
			Rotation = math.deg(math.atan2(dy, dx)),
			Theme = { BackgroundColor3 = key or "text" },
		}, parent)
		corner(bar, 1)
		return function(shown, delayTime)
			task.delay(delayTime or 0, function()
				tween(bar, {
					Position = UDim2.fromOffset(x1 + (shown and dx / 2 or 0), y1 + (shown and dy / 2 or 0)),
					Size = UDim2.fromOffset(shown and length or 0, 2),
					BackgroundTransparency = shown and 0 or 1,
				}, 0.11, Enum.EasingStyle.Sine)
			end)
		end
	end

	local function checkmark(parent, position, key)
		local holder = new("Frame", { Position = position, Size = UDim2.fromOffset(12, 12), BackgroundTransparency = 1 }, parent)
		local first = line(holder, 2, 6, 5, 9, key)
		local second = line(holder, 5, 9, 10, 3, key)
		return function(shown)
			first(shown, 0)
			second(shown, shown and 0.1 or 0)
		end
	end

	return { line = line, create = checkmark }
end

modules["elements/toggle"] = function()
	local base = import("elements/container")
	local painter = import("core/theme")
	local new = import("util/create")
	local tween = import("util/tween")
	local decorate = import("util/decorate")
	local buttons = import("components/button")
	local check = import("components/checkmark")
	local run = import("util/run")

	local Container, element, register, changed = base.Container, base.element, base.register, base.changed
	local theme, refreshers = painter.theme, painter.refreshers
	local corner, stroke = decorate.corner, decorate.stroke
	local animateButton, checkmark = buttons.animate, check.create

	function Container:CreateToggle(options)
		local window = self.window
		local row, right, left, text = self:_row(options.Name)
		local obj = element(self, options, row, left, text)
		local isSwitch = options.Style ~= "Checkbox"
		local box = new("TextButton", { Size = isSwitch and UDim2.fromOffset(36, 21) or UDim2.fromOffset(20, 20) }, right)
		corner(box, isSwitch and 11 or 7)
		local mark
		if isSwitch then
			mark = new("Frame", { Size = UDim2.fromOffset(15, 15), Position = UDim2.fromOffset(3, 3) }, box)
			corner(mark, 8)
		else
			stroke(box, "edge")
			mark = checkmark(box, UDim2.fromOffset(4, 4), "on")
		end
		animateButton(box)
		obj.CurrentValue = options.CurrentValue == true

		local function refresh()
			local on = obj.CurrentValue
			tween(box, { BackgroundColor3 = on and theme.accent or (isSwitch and theme.edge or theme.card) })
			if isSwitch then
				tween(mark, { Position = UDim2.fromOffset(on and 18 or 3, 3), BackgroundColor3 = on and theme.on or theme.sub }, 0.25, Enum.EasingStyle.Back)
			else
				mark(on)
			end
		end
		refreshers[refresh] = box

		function obj:Set(value)
			self.CurrentValue = value == true
			refresh()
			run(options.Callback, self.CurrentValue)
			changed(window)
		end
		function obj:Serialize()
			return self.CurrentValue
		end
		box.MouseButton1Click:Connect(function()
			obj:Set(not obj.CurrentValue)
		end)
		refresh()
		register(window, obj, options)
		return obj
	end
end

modules["components/draggable"] = function()
	local connections = import("core/connections")

	local UserInputService = game:GetService("UserInputService")

	local connect = connections.connect

	local function isPress(input)
		return input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
	end

	local function draggable(obj, fn, done)
		local active
		obj.InputBegan:Connect(function(input)
			if isPress(input) then
				active = input
				fn(input.Position, true)
			end
		end)
		local moved = connect(UserInputService.InputChanged, function(input)
			if active and (input.UserInputType == Enum.UserInputType.MouseMovement or input == active) then
				fn(input.Position, false)
			end
		end)
		local ended = connect(UserInputService.InputEnded, function(input)
			if active and isPress(input) then
				active = nil
				if done then
					done()
				end
			end
		end)
		obj.Destroying:Connect(function()
			moved:Disconnect()
			ended:Disconnect()
		end)
	end

	return draggable
end

modules["elements/slider"] = function()
	local base = import("elements/container")
	local new = import("util/create")
	local tween = import("util/tween")
	local decorate = import("util/decorate")
	local textbox = import("components/textbox")
	local draggable = import("components/draggable")
	local run = import("util/run")

	local Container, element, register, changed = base.Container, base.element, base.register, base.changed
	local corner = decorate.corner

	function Container:CreateSlider(options)
		local window = self.window
		local row, right, left, text = self:_row(options.Name)
		local obj = element(self, options, row, left, text)
		local min, max = options.Range[1], options.Range[2]
		local step = options.Increment or 1
		local track = new("TextButton", { Size = UDim2.fromOffset(80, 16), Theme = { BackgroundColor3 = "edge" } }, right)
		corner(track, 6)
		local clip = new("Frame", { Size = UDim2.fromScale(0, 1), BackgroundTransparency = 1, ClipsDescendants = true }, track)
		local fill = new("Frame", { Size = UDim2.fromOffset(80, 16), Theme = { BackgroundColor3 = "accent" } }, clip)
		corner(fill, 6)
		local value = textbox(right, "", "", 56)

		local function show()
			value.Text = obj.CurrentValue == 0 and "Auto" or tostring(obj.CurrentValue) .. (options.Suffix or "")
			local alpha = max > min and (obj.CurrentValue - min) / (max - min) or 0
			tween(clip, { Size = UDim2.fromScale(alpha, 1) }, 0.3)
		end

		function obj:Set(n)
			n = math.clamp(min + math.floor((n - min) / step + 0.5) * step, min, max)
			n = math.floor(n * 1000 + 0.5) / 1000
			local different = n ~= self.CurrentValue
			self.CurrentValue = n
			show()
			if different then
				run(options.Callback, n)
				changed(window)
			end
		end
		function obj:Serialize()
			return self.CurrentValue
		end

		draggable(track, function(position, began)
			if began then
				tween(fill, { BackgroundTransparency = 0.15 }, 0.15)
			end
			local alpha = math.clamp((position.X - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
			obj:Set(min + (max - min) * alpha)
		end, function()
			tween(fill, { BackgroundTransparency = 0 }, 0.15)
		end)
		value.FocusLost:Connect(function()
			local n = tonumber(string.match(value.Text, "-?[%d%.]+"))
			if n then
				obj:Set(n)
			end
			show()
		end)
		obj.CurrentValue = math.clamp(options.CurrentValue or min, min, max)
		show()
		register(window, obj, options)
		return obj
	end
end

modules["elements/input"] = function()
	local base = import("elements/container")
	local textbox = import("components/textbox")
	local run = import("util/run")

	local Container, element, register, changed = base.Container, base.element, base.register, base.changed

	function Container:CreateInput(options)
		local window = self.window
		local row, right, left, text = self:_row(options.Name)
		local obj = element(self, options, row, left, text)
		local box = textbox(right, options.CurrentValue or "", options.PlaceholderText, 140)
		obj.CurrentValue = box.Text
		function obj:Set(v)
			self.CurrentValue = tostring(v)
			box.Text = self.CurrentValue
			run(options.Callback, self.CurrentValue)
			changed(window)
		end
		function obj:Serialize()
			return self.CurrentValue
		end
		box.FocusLost:Connect(function()
			if box.Text ~= obj.CurrentValue then
				obj:Set(box.Text)
				if options.RemoveTextAfterFocusLost then
					box.Text, obj.CurrentValue = "", ""
				end
			end
		end)
		register(window, obj, options)
		return obj
	end
end

modules["components/chevron"] = function()
	local new = import("util/create")
	local check = import("components/checkmark")

	local line = check.line

	local function addChevron(head)
		head.TextXAlignment = Enum.TextXAlignment.Left
		head.TextTruncate = Enum.TextTruncate.AtEnd
		new("UIPadding", { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 28) }, head)
		local chevron = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(1, 14, 0.5, 0), Size = UDim2.fromOffset(12, 12), BackgroundTransparency = 1 }, head)
		line(chevron, 2, 4, 6, 8, "sub")(true)
		line(chevron, 6, 8, 10, 4, "sub")(true)
		return chevron
	end

	return addChevron
end

modules["components/choice"] = function()
	local painter = import("core/theme")
	local buttons = import("components/button")
	local check = import("components/checkmark")
	local tween = import("util/tween")
	local decorate = import("util/decorate")

	local theme, paint = painter.theme, painter.paint
	local button, checkmark, pad = buttons.create, check.create, decorate.pad

	local function choiceItem(parent, text)
		local item = button(parent, text, 140, "pop")
		item.Size = UDim2.new(1, 0, 0, 30)
		item.TextXAlignment = Enum.TextXAlignment.Left
		pad(item, 9)
		local tick = checkmark(item, UDim2.new(1, -12, 0.5, -6))
		item.MouseEnter:Connect(function()
			tween(item, { BackgroundColor3 = theme.hi }, 0.15)
		end)
		item.MouseLeave:Connect(function()
			tween(item, { BackgroundColor3 = theme.pop }, 0.15)
		end)
		return item, function(on)
			paint(item, { TextColor3 = on and "text" or "sub" })
			tick(on)
		end
	end

	return choiceItem
end

modules["elements/dropdown"] = function()
	local base = import("elements/container")
	local new = import("util/create")
	local tween = import("util/tween")
	local decorate = import("util/decorate")
	local buttons = import("components/button")
	local popups = import("components/popup")
	local addChevron = import("components/chevron")
	local choiceItem = import("components/choice")
	local list = import("util/layout")
	local run = import("util/run")

	local Container, element, register, changed = base.Container, base.element, base.register, base.changed
	local pad = decorate.pad
	local button = buttons.create
	local openPopup, closePopup = popups.open, popups.close

	function Container:CreateDropdown(options)
		local window = self.window
		local row, right, left, text = self:_row(options.Name)
		local obj = element(self, options, row, left, text)
		local multi = options.MultipleOptions
		local choices = table.clone(options.Options)
		local head = button(right, "", 146)
		local chevron = addChevron(head)

		local function selection(v)
			if type(v) == "string" then
				v = { v }
			end
			return table.clone(v or {})
		end
		local function show()
			head.Text = #obj.CurrentOption > 0 and table.concat(obj.CurrentOption, ", ") or "None"
		end

		function obj:Set(v)
			self.CurrentOption = selection(v)
			show()
			run(options.Callback, table.clone(self.CurrentOption))
			changed(window)
		end
		function obj:Refresh(newChoices)
			choices = table.clone(newChoices)
			closePopup()
		end
		function obj:Serialize()
			return table.clone(self.CurrentOption)
		end

		head.MouseButton1Click:Connect(function()
			local height = math.min(#choices, 7) * 32 + 10
			tween(chevron, { Rotation = 180 }, 0.15)
			local opened = openPopup(head, 160, height, function(frame)
				local scroll = new("ScrollingFrame", {
					Size = UDim2.new(1, 0, 0, height),
					BackgroundTransparency = 1,
					CanvasSize = UDim2.fromOffset(0, #choices * 32 + 10),
					ScrollBarThickness = 2,
				}, frame)
				pad(scroll, 5, 5)
				list(scroll, 2)
				for _, choice in ipairs(choices) do
					local item, setOn = choiceItem(scroll, choice)
					local function mark()
						setOn(table.find(obj.CurrentOption, choice) ~= nil)
					end
					mark()
					item.MouseButton1Click:Connect(function()
						if multi then
							local now = table.clone(obj.CurrentOption)
							local i = table.find(now, choice)
							if i then
								table.remove(now, i)
							else
								table.insert(now, choice)
							end
							obj:Set(now)
							mark()
						else
							obj:Set(choice)
							closePopup()
						end
					end)
				end
			end)
			opened.Destroying:Connect(function()
				tween(chevron, { Rotation = 0 }, 0.15)
			end)
		end)
		obj.CurrentOption = selection(options.CurrentOption)
		show()
		register(window, obj, options)
		return obj
	end
end

modules["elements/keybind"] = function()
	local base = import("elements/container")
	local tween = import("util/tween")
	local new = import("util/create")
	local buttons = import("components/button")
	local run = import("util/run")

	local Container, element, register, changed = base.Container, base.element, base.register, base.changed
	local TweenService = game:GetService("TweenService")
	local button = buttons.create

	function Container:CreateKeybind(options)
		local window = self.window
		local row, right, left, text = self:_row(options.Name)
		local obj = element(self, options, row, left, text)
		local b = button(right, "", 64)
		b.AutomaticSize = Enum.AutomaticSize.X
		new("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) }, b)
		obj.CurrentKeybind = options.CurrentKeybind or "F"
		b.Text = obj.CurrentKeybind

		function obj:Set(name)
			self.CurrentKeybind = name
			b.Text = name
			b.TextTransparency = 1
			tween(b, { TextTransparency = 0 })
			run(options.OnChanged, name)
			changed(window)
		end
		function obj:Serialize()
			return self.CurrentKeybind
		end
		b.MouseButton1Click:Connect(function()
			window.binding = { element = obj, button = b }
			b.Text = "..."
			local pulse = TweenService:Create(b, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { TextTransparency = 0.7 })
			window.binding.pulse = pulse
			pulse:Play()
		end)
		table.insert(window.keybinds, { element = obj, options = options })
		register(window, obj, options)
		return obj
	end
end

modules["elements/colorPicker"] = function()
	local base = import("elements/container")
	local new = import("util/create")
	local tween = import("util/tween")
	local decorate = import("util/decorate")
	local buttons = import("components/button")
	local textbox = import("components/textbox")
	local popups = import("components/popup")
	local draggable = import("components/draggable")
	local run = import("util/run")

	local Container, element, register, changed = base.Container, base.element, base.register, base.changed
	local corner, stroke = decorate.corner, decorate.stroke
	local animateButton = buttons.animate
	local openPopup = popups.open

	function Container:CreateColorPicker(options)
		local window = self.window
		local row, right, left, text = self:_row(options.Name)
		local obj = element(self, options, row, left, text)
		local swatch = new("TextButton", { Size = UDim2.fromOffset(22, 22), BackgroundColor3 = options.Color or Color3.new(1, 1, 1) }, right)
		corner(swatch, 7)
		stroke(swatch, "edge")
		animateButton(swatch)
		obj.Color = swatch.BackgroundColor3
		local sync

		function obj:Set(color)
			self.Color = color
			tween(swatch, { BackgroundColor3 = color })
			if sync then
				sync()
			end
			run(options.Callback, color)
			changed(window)
		end
		function obj:Serialize()
			return self.Color:ToHex()
		end

		swatch.MouseButton1Click:Connect(function()
			openPopup(swatch, 200, 246, function(frame)
				local h, s, v = obj.Color:ToHSV()
				local radius = 75
				local wheel = new("TextButton", { Position = UDim2.fromOffset(25, 14), Size = UDim2.fromOffset(150, 150), BackgroundTransparency = 1 }, frame)
				for y = 0, 149 do
					local dy = y + 0.5 - radius
					local half = math.floor(math.sqrt(radius * radius - dy * dy) + 0.5)
					local stops = {}
					for i = 0, 16 do
						local dx = (i / 8 - 1) * half
						local hue = (math.atan2(dy, dx) / (math.pi * 2)) % 1
						local saturation = math.min(math.sqrt(dx * dx + dy * dy) / radius, 1)
						table.insert(stops, ColorSequenceKeypoint.new(i / 16, Color3.fromHSV(hue, saturation, 1)))
					end
					local line = new("Frame", {
						Position = UDim2.fromOffset(radius - half, y),
						Size = UDim2.fromOffset(half * 2, y < 149 and 2 or 1),
						BackgroundColor3 = Color3.new(1, 1, 1),
					}, wheel)
					new("UIGradient", { Color = ColorSequence.new(stops) }, line)
				end
				local dim = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(), BackgroundTransparency = 1, ZIndex = 2 }, wheel)
				corner(dim, radius)
				local ring = new("Frame", { Position = UDim2.fromOffset(1, 1), Size = UDim2.fromOffset(148, 148), BackgroundTransparency = 1, ZIndex = 3 }, wheel)
				corner(ring, radius - 1)
				new("UIStroke", { Thickness = 3, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Theme = { Color = "pop" } }, ring)
				local knob = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(12, 12), BackgroundTransparency = 1, ZIndex = 4 }, wheel)
				corner(knob, 6)
				new("UIStroke", { Thickness = 2, Color = Color3.new() }, knob)
				local bright = new("TextButton", { Position = UDim2.fromOffset(12, 176), Size = UDim2.fromOffset(176, 16), BackgroundColor3 = Color3.new(1, 1, 1) }, frame)
				corner(bright, 6)
				local gradient = new("UIGradient", {}, bright)
				local mark = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(4, 20), Theme = { BackgroundColor3 = "text" } }, bright)
				local hex = textbox(frame, "", "#FFFFFF", 176)
				hex.Position = UDim2.fromOffset(12, 204)

				sync = function()
					local nh, ns, nv = obj.Color:ToHSV()
					if nv > 0 then
						h, s = nh, ns
					end
					v = nv
					local angle = h * math.pi * 2
					knob.Position = UDim2.fromOffset(radius + math.cos(angle) * s * radius, radius + math.sin(angle) * s * radius)
					gradient.Color = ColorSequence.new(Color3.new(), Color3.fromHSV(h, s, 1))
					mark.Position = UDim2.new(v, (0.5 - v) * 4, 0.5, 0)
					dim.BackgroundTransparency = math.max(v, 0.15)
					hex.Text = "#" .. string.upper(obj.Color:ToHex())
				end
				sync()

				draggable(wheel, function(position)
					local d = Vector2.new(position.X, position.Y) - (wheel.AbsolutePosition + wheel.AbsoluteSize / 2)
					h = (math.atan2(d.Y, d.X) / (math.pi * 2)) % 1
					s = math.clamp(d.Magnitude / math.max(wheel.AbsoluteSize.X / 2, 1), 0, 1)
					v = v > 0 and v or 1
					obj:Set(Color3.fromHSV(h, s, v))
				end)
				draggable(bright, function(position)
					v = math.clamp((position.X - bright.AbsolutePosition.X) / math.max(bright.AbsoluteSize.X, 1), 0, 1)
					obj:Set(Color3.fromHSV(h, s, v))
				end)
				hex.FocusLost:Connect(function()
					local ok, color = pcall(Color3.fromHex, hex.Text)
					if ok then
						obj:Set(color)
					else
						sync()
					end
				end)
			end)
		end)
		register(window, obj, options)
		return obj
	end
end

modules["elements/label"] = function()
	local base = import("elements/container")
	local tween = import("util/tween")

	local Container, element = base.Container, base.element

	function Container:CreateLabel(value)
		local row, _, left, text = self:_row(value)
		local obj = element(self, { Name = value }, row, left, text)
		function obj:Set(v)
			text.Text = v
			text.TextTransparency = 1
			tween(text, { TextTransparency = 0 })
		end
		return obj
	end
end

modules["elements/paragraph"] = function()
	local base = import("elements/container")
	local label = import("components/label")
	local scroller = import("components/scroller")

	local Container, element = base.Container, base.element

	function Container:CreateParagraph(options)
		local row, _, left = self:_row(options.Title, 70)
		left:Destroy()
		local title = label(row, options.Title, 14, "text", { Position = UDim2.fromOffset(0, 8) })
		local area = scroller(row, 34)
		area.Position = UDim2.fromOffset(0, 30)
		local body = label(area, options.Content, 13, "sub", {
			Size = UDim2.new(1, -6, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			TextWrapped = true,
			TextYAlignment = Enum.TextYAlignment.Top,
		})
		local obj = element(self, { Name = options.Title }, row)
		function obj:Set(new_)
			title.Text, body.Text = new_.Title, new_.Content
		end
		return obj
	end
end

modules["elements/divider"] = function()
	local base = import("elements/container")

	local Container, element = base.Container, base.element

	function Container:CreateDivider()
		local row = self:_row("", 14)
		local obj = element(self, { Name = "" }, row)
		return obj
	end
end

modules["window/tabs"] = function()
	local Window = import("window/base")
	local base = import("elements/container")
	local painter = import("core/theme")
	local new = import("util/create")
	local tween = import("util/tween")
	local decorate = import("util/decorate")
	local list = import("util/layout")
	local label = import("components/label")
	local background = import("window/background")
	local popups = import("components/popup")
	local iconImage = import("assets/icon")

	import("elements/button")
	import("elements/toggle")
	import("elements/slider")
	import("elements/input")
	import("elements/dropdown")
	import("elements/keybind")
	import("elements/colorPicker")
	import("elements/label")
	import("elements/paragraph")
	import("elements/divider")

	local Container = base.Container
	local theme = painter.theme
	local corner, pad = decorate.corner, decorate.pad
	local closePopup = popups.close

	local Tab = setmetatable({}, Container)
	Tab.__index = Tab

	function Tab:CreateSection(name, side)
		local column = self.columns[side == "Left" and 1 or side == "Right" and 2 or self.count % 2 + 1]
		self.count += 1
		self.columns[1].Size = self.count == 1 and UDim2.new(1, -8, 0, 0) or UDim2.new(0.5, -10, 0, 0)
		local frame = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = self.count }, column)
		list(frame, 7)
		label(frame, "    " .. name, 12, "sub")
		local card = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Theme = { BackgroundColor3 = "panel" } }, frame)
		card.BackgroundTransparency = background.cardTransparency(self.window)
		corner(card, 18)
		pad(card, 14)
		list(card)
		local section = setmetatable({ window = self.window, rows = {}, frame = frame, name = string.lower(name), card = card }, Container)
		function section:_card()
			return card
		end
		table.insert(self.sections, section)
		self.current = section
		return section
	end

	for name, method in pairs(Container) do
		if string.sub(name, 1, 6) == "Create" then
			Tab[name] = function(self, ...)
				return method(self.current or self:CreateSection("General"), ...)
			end
		end
	end

	function Window:CreateTabGroup(name)
		self.order += 1
		label(self.sidebar, "  " .. name, 12, "sub", { Size = UDim2.new(1, 0, 0, 30), LayoutOrder = self.order, TextYAlignment = Enum.TextYAlignment.Bottom })
	end

	function Window:CreateTab(name, icon)
		self.order += 1
		local b = new("TextButton", { Size = UDim2.new(1, 0, 0, 38), LayoutOrder = self.order, BackgroundTransparency = 1, Theme = { BackgroundColor3 = "hi" } }, self.sidebar)
		corner(b, 12)
		local offset = 12
		local iconScale
		if icon then
			local image = new("ImageLabel", {
				Position = UDim2.fromOffset(10, 10),
				Size = UDim2.fromOffset(18, 18),
				BackgroundTransparency = 1,
				Image = iconImage(icon),
				Theme = { ImageColor3 = "text" },
			}, b)
			iconScale = new("UIScale", {}, image)
			offset = 38
		end
		local title = label(b, name, 15, "text", { Position = UDim2.fromOffset(offset, 9), Size = UDim2.new(1, -offset, 0, 20) })

		local page = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Visible = false }, self.pages)
		local scroll = new("ScrollingFrame", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			CanvasSize = UDim2.new(),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			ScrollingDirection = Enum.ScrollingDirection.Y,
			ScrollBarThickness = 3,
			Theme = { ScrollBarImageColor3 = "edge" },
		}, page)
		local columns = {}
		for i = 1, 2 do
			columns[i] = new("Frame", {
				Position = UDim2.new((i - 1) * 0.5, (i - 1) * 2, 0, 0),
				Size = UDim2.new(0.5, -10, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundTransparency = 1,
			}, scroll)
			list(columns[i], 12)
			pad(columns[i], 0, 6)
		end

		local tab = setmetatable({ window = self, page = page, scroll = scroll, columns = columns, sections = {}, count = 0, button = b, title = title, iconScale = iconScale }, Tab)
		table.insert(self.tabs, tab)
		b.MouseButton1Click:Connect(function()
			self:SelectTab(tab)
		end)
		local function hover(transparency)
			if self.selected ~= tab then
				tween(b, { BackgroundTransparency = transparency }, 0.15)
			end
		end
		b.MouseEnter:Connect(function()
			hover(0.5)
		end)
		b.MouseLeave:Connect(function()
			hover(1)
		end)
		if not self.selected then
			self:SelectTab(tab)
		else
			title.TextColor3 = theme.sub
		end
		return tab
	end

	local function reveal(tab)
		tab.turn = (tab.turn or 0) + 1
		local turn = tab.turn
		local canvas = tab.stage
		if not canvas then
			canvas = new("CanvasGroup", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1 }, tab.page)
			tab.scroll.Parent = canvas
			tab.stage = canvas
		end
		canvas.Position = UDim2.fromOffset(0, 28)
		canvas.GroupTransparency = 1
		tween(canvas, { Position = UDim2.new(), GroupTransparency = 0 }, 0.35, Enum.EasingStyle.Quart)
		task.delay(0.4, function()
			if tab.turn == turn and not tab.window.destroyed then
				tab.scroll.Parent = tab.page
				tab.stage = nil
				canvas:Destroy()
			end
		end)
	end

	function Window:SelectTab(tab)
		closePopup()
		local switched = self.selected ~= nil and self.selected ~= tab
		self.selected = tab
		for _, other in ipairs(self.tabs) do
			local on = other == tab
			other.page.Visible = on
			local image = other.button:FindFirstChildOfClass("ImageLabel")
			if image then
				tween(image, { ImageColor3 = on and theme.text or theme.sub })
			end
			if other.iconScale then
				tween(other.iconScale, { Scale = on and 1.12 or 1 })
			end
			tween(other.button, { BackgroundTransparency = on and 0 or 1 })
			tween(other.title, { TextColor3 = on and theme.text or theme.sub })
		end
		self:_filter()
		if switched then
			reveal(tab)
		end
	end
end

modules["window/search"] = function()
	local Window = import("window/base")
	local tween = import("util/tween")

	function Window:_filter()
		local tab = self.selected
		if not tab then
			return
		end
		local query = string.lower(self.search.Text)
		local found = false
		for _, section in ipairs(tab.sections) do
			local any = false
			for _, info in ipairs(section.rows) do
				local match = not info.hidden
					and (query == "" or string.find(section.name, query, 1, true) or string.find(info.name, query, 1, true)) ~= nil
				if match then
					info.frame.Visible = true
					any = true
				end
				tween(info.frame, { Size = UDim2.new(1, 0, 0, match and info.height or 0) })
				info.line.Visible = match
				if not match then
					task.delay(0.22, function()
						if info.frame.Size.Y.Offset < 1 then
							info.frame.Visible = false
						end
					end)
				end
			end
			section.frame.Visible = any or #section.rows == 0
			found = found or section.frame.Visible
			local first = true
			for _, info in ipairs(section.rows) do
				if info.line.Visible then
					info.line.Visible = not first
					first = false
				end
			end
		end
		self.empty.Visible = query ~= "" and not found
	end
end

modules["window/appearance"] = function()
	local Velo = import("core/library")
	local painter = import("core/theme")
	local tween = import("util/tween")
	local new = import("util/create")
	local decorate = import("util/decorate")
	local popups = import("components/popup")
	local Window = import("window/base")

	local theme, painted, refreshers = painter.theme, painter.painted, painter.refreshers
	local closePopup = popups.close

	function Window:SetTheme(name)
		local colors = type(name) == "table" and name or Velo.Themes[name]
		if not colors then
			return
		end
		for key, color in pairs(colors) do
			theme[key] = color
		end
		for obj, map in pairs(painted) do
			if obj.Parent then
				for prop, key in pairs(map) do
					tween(obj, { [prop] = theme[key] }, 0.3)
				end
			end
		end
		for refresh in pairs(refreshers) do
			refresh()
		end
		if self.selected then
			self:SelectTab(self.selected)
		end
	end
	Window.ModifyTheme = Window.SetTheme

	-- While animating, the content sits in a CanvasGroup so it fades as one picture.
	local function stage(frame)
		local canvas = new("CanvasGroup", { Size = UDim2.fromScale(1, 1), GroupTransparency = frame.Visible and 0 or 1, Theme = { BackgroundColor3 = "base" } })
		decorate.corner(canvas, 26)
		for _, child in ipairs(frame:GetChildren()) do
			if child:IsA("GuiObject") then
				child.Parent = canvas
			end
		end
		canvas.Parent = frame
		frame.BackgroundTransparency = 1
		return canvas
	end

	local function unstage(window)
		local frame, canvas = window.frame, window.stage
		window.stage = nil
		for _, child in ipairs(canvas:GetChildren()) do
			if child:IsA("GuiObject") then
				child.Parent = frame
			end
		end
		frame.BackgroundTransparency = 0
		frame:FindFirstChildOfClass("UIStroke").Transparency = 0
		canvas:Destroy()
	end

	function Window:_animate(visible)
		local frame = self.frame
		if not visible and not frame.Visible then
			return
		end
		self.turn = (self.turn or 0) + 1
		local turn = self.turn
		if not self.stage then
			if frame.Visible or not self.home then
				self.home = frame.Position
			end
			self.stage = stage(frame)
		end
		local stroke = frame:FindFirstChildOfClass("UIStroke")
		local low = self.home + UDim2.fromOffset(0, 18)
		if not frame.Visible then
			stroke.Transparency = 1
			frame.Position = low
			frame.Visible = true
		end
		local time = visible and 0.28 or 0.18
		local direction = visible and Enum.EasingDirection.Out or Enum.EasingDirection.In
		tween(frame, { Position = visible and self.home or low }, time, Enum.EasingStyle.Quart, direction)
		tween(self.stage, { GroupTransparency = visible and 0 or 1 }, time, Enum.EasingStyle.Sine, direction)
		tween(stroke, { Transparency = visible and 0 or 1 }, time, Enum.EasingStyle.Sine, direction)
		task.delay(time + 0.05, function()
			if self.turn ~= turn or not self.stage then
				return
			end
			if not visible then
				frame.Visible = false
				frame.Position = self.home
			end
			unstage(self)
		end)
	end

	function Window:SetVisibility(visible)
		if self.destroyed or visible == self.visible then
			return
		end
		closePopup()
		self.visible = visible
		self:_animate(visible)
	end

	function Window:SetToggleKey(key)
		self.toggleBind = typeof(key) == "EnumItem" and key.Name or key
	end

	function Window:Minimize()
		self:SetVisibility(false)
	end
end

modules["window/configuration"] = function()
	local Velo = import("core/library")
	local storage = import("util/storage")
	local Window = import("window/base")

	local HttpService = game:GetService("HttpService")

	local readFile, writeFile = storage.read, storage.write

	function Window:_path(profile)
		return self.folder, self.fileName .. "_" .. (profile or self.profile) .. ".json"
	end

	function Window:SaveConfiguration()
		if not self.saving then
			return
		end
		local data = {}
		for flag, obj in pairs(Velo.Flags) do
			data[flag] = obj:Serialize()
		end
		local folder, file = self:_path()
		writeFile(folder, file, HttpService:JSONEncode(data))
	end

	local function apply(data)
		for flag, value in pairs(data) do
			local obj = Velo.Flags[flag]
			if obj then
				if obj.Color then
					value = Color3.fromHex(value)
				end
				pcall(obj.Set, obj, value)
			end
		end
	end

	function Window:LoadConfiguration()
		if not self.saving then
			return false
		end
		local folder, file = self:_path()
		local raw = readFile(folder .. "/" .. file)
		local ok, data = pcall(HttpService.JSONDecode, HttpService, raw or "")
		self.loading = true
		if ok then
			apply(data)
		end
		self.loading = false
		self.autoSave = true
		return ok
	end

	function Window:ResetConfiguration()
		self.loading = true
		apply(self.defaults)
		self.loading = false
		self:SaveConfiguration()
	end

	function Window:ResetToDefaultsForProfile()
		self.loading = true
		apply(self.defaults)
		self.loading = false
		self:LoadConfiguration()
	end
end

modules["window/destroy"] = function()
	local Velo = import("core/library")
	local painter = import("core/theme")
	local screen = import("core/screen")
	local connections = import("core/connections")
	local groupFade = import("util/groupFade")
	local popups = import("components/popup")
	local Window = import("window/base")

	local painted, refreshers = painter.painted, painter.refreshers
	local closePopup = popups.close

	function Window:Destroy()
		if self.destroyed or not screen.gui then
			return
		end
		closePopup()
		self:SetVisibility(false)
		self.destroyed = true
		for _, holder in ipairs(screen.toasts:GetChildren()) do
			local card = holder:FindFirstChildOfClass("CanvasGroup")
			if card then
				groupFade(card, false, 0.18)
			end
		end
		task.delay(0.3, function()
			for _, c in ipairs(connections.list) do
				c:Disconnect()
			end
			table.clear(connections.list)
			table.clear(painted)
			table.clear(refreshers)
			table.clear(Velo.Flags)
			screen.gui:Destroy()
			screen.gui = nil
		end)
	end
end

modules["window/layout"] = function()
	local screen = import("core/screen")
	local new = import("util/create")
	local decorate = import("util/decorate")
	local list = import("util/layout")
	local label = import("components/label")
	local tween = import("util/tween")
	local Velo = import("core/library")

	local corner, stroke, pad = decorate.corner, decorate.stroke, decorate.pad

	local function buildLayout(window, options)
		local viewport = workspace.CurrentCamera.ViewportSize
		screen.scale = math.min(options.Scale or 1, (viewport.X - 24) / 800, (viewport.Y - 24) / 600)
		screen.toastScale.Scale = math.clamp(screen.scale, 0.8, 1.2)

		local frame = new("Frame", {
			AnchorPoint = Vector2.new(0.5, 0),
			Position = UDim2.new(0.5, 0, 0.5, -300 * screen.scale),
			Size = UDim2.fromOffset(800, 600),
			Visible = false,
			Theme = { BackgroundColor3 = "base" },
		}, screen.gui)
		corner(frame, 26)
		stroke(frame)
		window.frame = frame
		window.scale = new("UIScale", { Scale = screen.scale }, frame)

		local side = new("Frame", { Size = UDim2.new(0, 184, 1, 0), Theme = { BackgroundColor3 = "panel" } }, frame)
		corner(side, 26)
		new("Frame", { Position = UDim2.new(1, -26, 0, 0), Size = UDim2.new(0, 26, 1, 0), Theme = { BackgroundColor3 = "panel" } }, side)
		window.backdrop = new("CanvasGroup", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Visible = false, ZIndex = 2 }, frame)
		corner(window.backdrop, 26)
		local aside = new("Frame", { Size = UDim2.new(0, 184, 1, 0), BackgroundTransparency = 1, ZIndex = 3 }, frame)
		local logo = label(aside, options.Name or "Velo", 28, "text", { Position = UDim2.fromOffset(18, 17), Size = UDim2.new(1, -24, 0, 34), Font = Enum.Font.GothamBold, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 2 })
		window.sidebar = new("ScrollingFrame", {
			Position = UDim2.fromOffset(6, 66),
			Size = UDim2.new(1, -12, 1, -76),
			BackgroundTransparency = 1,
			CanvasSize = UDim2.new(),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			ScrollBarThickness = 0,
		}, aside)
		list(window.sidebar, 4)
		pad(window.sidebar, 4, 2)

		local grip = new("Frame", { Size = UDim2.new(1, 0, 0, 62), BackgroundTransparency = 1, Active = true, ZIndex = 3 }, frame)

		local header = new("Frame", { Position = UDim2.fromOffset(200, 16), Size = UDim2.new(1, -216, 0, 34), BackgroundTransparency = 1, ZIndex = 4 }, frame)
		window.pages = new("Frame", { Position = UDim2.fromOffset(200, 62), Size = UDim2.new(1, -216, 1, -78), BackgroundTransparency = 1, ClipsDescendants = true, ZIndex = 3 }, frame)

		window.empty = label(window.pages, "No results. Try another name.", 15, "sub", {
			Position = UDim2.fromOffset(0, 30),
			TextXAlignment = Enum.TextXAlignment.Center,
			Visible = false,
			ZIndex = 2,
		})
		new("Frame", { Position = UDim2.fromOffset(183, 0), Size = UDim2.new(0, 1, 1, 0), ZIndex = 3, Theme = { BackgroundColor3 = "line" } }, frame)

		local controls = new("Frame", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromScale(1, 0), Size = UDim2.fromOffset(68, 34), Theme = { BackgroundColor3 = "hi" } }, header)
		corner(controls, 12)
		pad(controls, 3, 2)
		list(controls, 2, true)
		local function control(rotations, onClick)
			local b = new("TextButton", { Size = UDim2.fromOffset(30, 28), BackgroundTransparency = 1, Theme = { BackgroundColor3 = "text" } }, controls)
			corner(b, 9)
			for _, r in ipairs(rotations) do
				local bar = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(12, 2), Rotation = r, Theme = { BackgroundColor3 = "text" } }, b)
				corner(bar, 1)
			end
			b.MouseEnter:Connect(function()
				tween(b, { BackgroundTransparency = 0.85 }, 0.15)
			end)
			b.MouseLeave:Connect(function()
				tween(b, { BackgroundTransparency = 1 }, 0.15)
			end)
			b.MouseButton1Click:Connect(function()
				b.BackgroundTransparency = 1
				onClick()
			end)
		end
		control({ 0 }, function()
			window:SetVisibility(false)
			Velo:Notify({ Title = "UI hidden", Content = "Press " .. window.toggleBind .. " to open it again." })
		end)
		control({ 45, -45 }, function()
			window:Destroy()
		end)

		return frame, header, logo, grip
	end

	return buildLayout
end

modules["window/header"] = function()
	local painter = import("core/theme")
	local new = import("util/create")
	local tween = import("util/tween")
	local decorate = import("util/decorate")
	local list = import("util/layout")
	local buttons = import("components/button")
	local textbox = import("components/textbox")
	local addChevron = import("components/chevron")
	local choiceItem = import("components/choice")
	local popups = import("components/popup")
	local scroller = import("components/scroller")
	local iconImage = import("assets/icon")

	local paint, pad = painter.paint, decorate.pad
	local button = buttons.create
	local openPopup, closePopup = popups.open, popups.close

	local function buildHeader(window, options, header)
		window.search = textbox(header, "", "Search", 220)
		window.search.AnchorPoint = Vector2.new(1, 0)
		window.search.Position = UDim2.new(1, -78, 0, 0)
		window.search.Size = UDim2.fromOffset(230, 34)
		window.search.TextXAlignment = Enum.TextXAlignment.Left
		window.search:FindFirstChildOfClass("UICorner").CornerRadius = UDim.new(1, 0)
		pad(window.search, 0)
		window.search:FindFirstChildOfClass("UIPadding").PaddingLeft = UDim.new(0, 34)
		local glass = new("ImageLabel", { Position = UDim2.fromOffset(-22, 10), Size = UDim2.fromOffset(14, 14), BackgroundTransparency = 1, Image = iconImage("search"), Theme = { ImageColor3 = "sub" } }, window.search)
		paint(window.search, { BackgroundColor3 = "panel" })
		window.search:GetPropertyChangedSignal("Text"):Connect(function()
			window:_filter()
		end)

		if options.Profiles then
			local picker = button(header, window.profile, 150, "panel")
			picker.Size = UDim2.fromOffset(150, 34)
			picker:FindFirstChildOfClass("UICorner").CornerRadius = UDim.new(1, 0)
			local pickerChevron = addChevron(picker)
			picker.MouseButton1Click:Connect(function()
				local height = math.min(#options.Profiles, 7) * 32 + 10
				tween(pickerChevron, { Rotation = 180 }, 0.15)
				local opened = openPopup(picker, 150, height, function(f)
					local inner = scroller(f, height)
					pad(inner, 5, 5)
					list(inner, 2)
					for _, name in ipairs(options.Profiles) do
						local item, setOn = choiceItem(inner, name)
						setOn(name == window.profile)
						item.MouseButton1Click:Connect(function()
							window:SaveConfiguration()
							window.profile = name
							picker.Text = name
							window:ResetToDefaultsForProfile()
							closePopup()
						end)
					end
				end)
				opened.Destroying:Connect(function()
					tween(pickerChevron, { Rotation = 0 }, 0.15)
				end)
			end)
		end
	end

	return buildHeader
end

modules["window/input"] = function()
	local connections = import("core/connections")
	local run = import("util/run")
	local draggable = import("components/draggable")
	local popups = import("components/popup")

	local UserInputService = game:GetService("UserInputService")

	local connect = connections.connect
	local closePopup = popups.close

	local function bindInput(window, frame, header, logo, grip)
		for _, handle in ipairs({ header, logo, grip }) do
			handle.Active = true
			local start, origin
			draggable(handle, function(position, began)
				if began then
					start, origin = position, frame.Position
					closePopup()
				else
					local d = position - start
					frame.Position = origin + UDim2.fromOffset(d.X, d.Y)
				end
			end)
		end

		connect(UserInputService.InputBegan, function(input, processed)
			if input.UserInputType ~= Enum.UserInputType.Keyboard then
				return
			end
			local name = input.KeyCode.Name
			local binding = window.binding
			if binding then
				window.binding = nil
				binding.pulse:Cancel()
				binding.button.TextTransparency = 0
				if name == "Escape" then
					binding.button.Text = binding.element.CurrentKeybind
				else
					binding.element:Set(name)
				end
				return
			end
			if name == window.searchBind and (UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl)) then
				window.search:CaptureFocus()
				return
			end
			local shift = name == "LeftShift" or name == "RightShift"
			if UserInputService:GetFocusedTextBox() or (processed and not shift) then
				return
			end
			if name == window.toggleBind or (shift and window.toggleBind == "Shift") then
				window:SetVisibility(not window.visible)
			end
			for _, bind in ipairs(window.keybinds) do
				if bind.element.CurrentKeybind == name then
					run(bind.options.Callback, bind.options.HoldToInteract and true or name)
				end
			end
		end)
		connect(UserInputService.InputEnded, function(input)
			for _, bind in ipairs(window.keybinds) do
				if bind.options.HoldToInteract and input.KeyCode.Name == bind.element.CurrentKeybind then
					run(bind.options.Callback, false)
				end
			end
		end)
	end

	return bindInput
end

modules["window/create"] = function()
	local Velo = import("core/library")
	local painter = import("core/theme")
	local screen = import("core/screen")
	local loadingScreen = import("overlays/loading")
	local keySystem = import("overlays/keySystem")
	local joinPrompt = import("overlays/discord")
	local Window = import("window/base")
	local buildLayout = import("window/layout")
	local buildHeader = import("window/header")
	local bindInput = import("window/input")
	import("window/background")

	local function keyName(key, default)
		if typeof(key) == "EnumItem" then
			return key.Name
		end
		return key or default
	end

	function Velo:CreateWindow(options)
		screen.ensure()
		local config = options.ConfigurationSaving or {}
		local folder = config.FolderName or "Velo"
		if options.Theme then
			for key, color in pairs(Velo.Themes[options.Theme] or options.Theme) do
				painter.theme[key] = color
			end
		end
		if options.LoadingTitle then
			loadingScreen(options.LoadingTitle, options.LoadingSubtitle or "")
		end
		if options.KeySystem then
			keySystem(options.KeySettings, folder)
		end

		local window = setmetatable({
			tabs = {},
			background = { enabled = false, transparency = 0.4 },
			order = 0,
			keybinds = {},
			defaults = {},
			visible = true,
			saving = config.Enabled == true,
			folder = folder,
			fileName = config.FileName or "config",
			profile = (options.Profiles and options.Profiles[1]) or "default",
			toggleBind = keyName(options.ToggleUIKeybind, "Shift"),
			searchBind = keyName(options.SearchKeybind, "K"),
		}, Window)

		local frame, header, logo, grip = buildLayout(window, options)
		buildHeader(window, options, header)
		window:SetBackgroundTransparency(window.background.transparency)
		if options.Background then
			window:SetBackground(options.Background)
		end
		bindInput(window, frame, header, logo, grip)

		task.defer(function()
			if not window.destroyed and window.visible then
				window:_animate(true)
			end
		end)

		joinPrompt(options.Discord, folder)

		return window
	end
end

modules["init"] = function()
	local Velo = import("core/library")

	import("overlays/notify")
	import("overlays/loading")
	import("overlays/keySystem")
	import("overlays/discord")
	import("window/tabs")
	import("window/search")
	import("window/appearance")
	import("window/configuration")
	import("window/destroy")
	import("window/create")

	return Velo
end

return import("init")
