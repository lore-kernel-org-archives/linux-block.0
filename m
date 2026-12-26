Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798270606;
	b=xNW42OmHNo98LU3a4ZSBYk6YgYrnWWQFf3PUhYc0q8UHy59QQo2U/iR9pD8c84LjYXJc
	 1G9rqUf398vaMjsvOP+dNhU1KAbIlGa/G8yd2te0MsD8Lsx6KZg1zvYli5zGsXuRbNSsV
	 58MxMFPDBzR+PnWNUtOovmS6e4iLC+Y5tDAnjuP4rLDkDzvmswUaJIyGgOrCi6pJ+o0Nl
	 UtwW7zs9jqm51PLJBzrQDvafvl35KintPghaRBPHXMQqvjdY1pFuUw24DQ336wtcnp/O+
	 LBfrDt6fuG2ofyRTFSzV2cEIWHzjxU3hagu9UkFSCxzg6CjFGvDTpPIhqAREgXuQ/Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798270606;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=mRP5wN7csdmeLiPaR5xnj14pGxI9awdymrDa6Wm5Teg=;
	b=qNRZfr2k/xah2PO9jgX0wTOq6j7VMrgc2I1z55p/X/A+mNjOl2ERBSLXOzo9ThRPumyx
	 rVDWBKKnVuuggabdSZc16iniW1WGCnqvEDh9+lDNhOhLwyTuBxZrns3jiNmH3Uoc16MJq
	 SKcQgtIxNZepoTLHv2/B+1N0BvBMKDwrgfXoMX7w6aQB2Ge2YR+1c5qQc6jitLCiawHXt
	 55duZB8uWJ8UiYdkWkLCzrEJ/Mu6eJUNJ0JnqxKV+HrSCZDNqjXr6R8kxxQNbBJlm2WJP
	 0vwKkPMn1+go44ckumFzuYDfhz9GpT9NLWTmHHr8OZi7HnxknefGJOAgacLyP2jtffA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OGlFFfYd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 343E9606A321;
	Sat, 26 Dec 2026 07:36:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OGlFFfYd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15B281F000D9;
	Sat, 26 Dec 2026 07:36:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798270605;
	bh=mRP5wN7csdmeLiPaR5xnj14pGxI9awdymrDa6Wm5Teg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=OGlFFfYd40OngVvXSHpZMZQ5Z1gaas7DdaTmxmNGyo4Gf8MX3rh5SWxE1j8rsuFu+
	 8DR2iIxxCAwTm0M8qY/x+xW2yMvVfrImSH4wc44GQaA2HDBzZd65VMzXOg2ZtM45DC
	 R1PgmSRlPfUVsz7UdPQB6xYgQMzK97U3i9km+DpIFOK3UXO92EQJ+r/8ZdXjq5RPWG
	 aN8D1smz/mh04oPsM02MDHa2H9S97eV2AKuywBTOXHk2PxUSsUM5wNuGFnXwvTJquw
	 cF2xuX4VPouHAFydDRUtTaLN0haFiOWpJw3OAHXwIBEB5pteROzuNnaAagQrALrHzo
	 wzLnIpELPe5DQ==
Message-ID: <d853b756-6c2f-4473-bf88-157cb944e7ec@kernel.org>
Date: Sat, 26 Dec 2026 16:36:42 +0900
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] null_blk: reject invalid blocksize in configfs
To: chenliming <chenliming@kaihong.com>, axboe@kernel.dk
Cc: linux-block@vger.kernel.org, stable@vger.kernel.org,
 john.g.garry@linux.dev
References: <20261225103813.1913953-1-chenliming@kaihong.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261225103813.1913953-1-chenliming@kaihong.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/25/26 19:38, chenliming wrote:
> From: Chen Liming <chenliming@kaihong.com>
> 
> Problem: null_validate_conf() never validated dev->blocksize.  configfs
> accepts any unsigned value, including 0.  With memory_backed enabled,
> powering on such a device is unsafe:
> 
>  - null_add_dev() passes dev->blocksize into queue_limits; when it is 0,
>    blk_validate_limits() treats logical_block_size as unset and defaults
>    the exported queue limit to 512 bytes (block/blk-settings.c).
>  - The driver nevertheless keeps dev->blocksize == 0 in copy_to_nullb(),
>    copy_from_nullb(), and null_handle_discard(), so min3(dev->blocksize,
>    ...) is always 0, the loops never advance, and the CPU spins with
>    nullb->lock held and interrupts disabled in null_handle_data_transfer().
> 
> This regressed when commit addc3a68de85 ("null_blk: Don't bother validating
> blocksize") removed driver-side checks in favour of the block layer, which
> does not reject zero (it upgrades the queue view to 512 only).
> 
> Fix: reject invalid blocksize with blk_validate_block_size() in
> null_validate_conf() so power-on fails before add_disk().  Default module
> parameter bs to SECTOR_SIZE at init when invalid, same spirit as the
> existing bs > PAGE_SIZE clamp in null_init().
> 
> Test environment: QEMU Standard PC (i440FX + PIIX), x86_64, 2 vCPUs, 2 GiB
> RAM.  BusyBox initramfs with configfs and dd.  CONFIG_BLK_DEV_NULL_BLK=y,
> CONFIG_CONFIGFS_FS=y.
> 
> Example QEMU:
> 
>  qemu-system-x86_64 -m 2G -smp 2 \\
>    -kernel arch/x86/boot/bzImage \\
>    -initrd /path/to/initramfs.cpio.gz \\
>    -append "console=ttyS0 rdinit=/init nokaslr" \\
>    -nographic -no-reboot
> 
> Kernel versions tested:
>  Bug kernel: 7.4.0-17106-g204d9a62039b (hang reproduced).
>  Fix kernel: 7.4.0-17107-ga1ecdab600c2 after rebuilding bzImage.
> 
> Test steps:
> 
> 1) Unpatched bug kernel:
> 
>  mount -t configfs none /sys/kernel/config
>  mkdir /sys/kernel/config/nullb/nb0
>  echo 1 > /sys/kernel/config/nullb/nb0/memory_backed
>  echo 0 > /sys/kernel/config/nullb/nb0/blocksize
>  echo 1 > /sys/kernel/config/nullb/nb0/power
> 
>  Observed: shell hangs during disk setup or first read; CPU spins in
>  copy_from_nullb().  If the disk appears, logical_block_size sysfs reads
>  512 while "dd if=/dev/nb0 of=/dev/null bs=512 count=1" hangs.
> 
> 2) Patched fix kernel (repeat mkdir/memory_backed/blocksize=0, then):
> 
>  echo 1 > /sys/kernel/config/nullb/nb0/power
> 
>  Observed: power fails; dmesg shows "invalid block size value".  Then set
>  blocksize=512, power=1, and dd completes.
> 
> Fixes: addc3a68de85 ("null_blk: Don't bother validating blocksize")
> Cc: stable@vger.kernel.org
> Tested-by: Chen Liming <chenliming@kaihong.com>
> Signed-off-by: Chen Liming <chenliming@kaihong.com>
> ---
>  drivers/block/null_blk/main.c | 11 ++++++++++-
>  1 file changed, 10 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/block/null_blk/main.c b/drivers/block/null_blk/main.c
> index d3eef8d3bc46..d10c6ae0dbbf 100644
> --- a/drivers/block/null_blk/main.c
> +++ b/drivers/block/null_blk/main.c
> @@ -1932,6 +1932,11 @@ static int null_validate_conf(struct nullb_device *dev)
>  		return -EINVAL;
>  	}
>  
> +	if (blk_validate_block_size(dev->blocksize)) {
> +		pr_err("invalid block size value\n");

		pr_err("Invalid block size %u\n", dev->blocksize);

> +		return -EINVAL;
> +	}
> +
>  	return 0;
>  }
>  
> @@ -2138,7 +2143,11 @@ static int __init null_init(void)
>  	unsigned int i;
>  	struct nullb *nullb;
>  
> -	if (g_bs > PAGE_SIZE) {
> +	if (blk_validate_block_size(g_bs)) {
> +		pr_warn("invalid block size\n");
> +		pr_warn("defaults block size to %u\n", SECTOR_SIZE);

		pr_err("Invalid block size %u\n", g_bs);
		return -EINVAL;

This is to be consistent with the debugfs side which returns an error instead of
tricking the user into beleiving the bad config worked (because if one does not
look at dmesg, they may not realize the default is being used).

With that fixed, feel free to add:

Reviewed-by: Damien Le Moal

> +		g_bs = SECTOR_SIZE;
> +	} else if (g_bs > PAGE_SIZE) {
>  		pr_warn("invalid block size\n");
>  		pr_warn("defaults block size to %lu\n", PAGE_SIZE);
>  		g_bs = PAGE_SIZE;

This one also should probably not default to a valid value so that the user is
aware of the bad setup...


-- 
Damien Le Moal
Western Digital Research
