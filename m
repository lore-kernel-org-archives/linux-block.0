Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438617;
	b=zSQXJI36HFypczkvGpsXY9hto2MhqGS8ocEc8LrklfGO8/o5/aYCt7eEYYqnYOq2sF/7
	 4/T5IyLKa/8qASGPreLi64XMBOHzKmgiZ//Z88lKErM44KgUmhK251T9jwZl7G4LzJieu
	 WS/LHCKnPEHD7ORigRKE22a2+NPuFD+fMmTFHJto1msp7U/A+NYG+aSBXN9o9dKa2+TNH
	 APiwL8VLIJktjC/Lq5vO1yjIhMxxp92AwsyrtOVW5Uo/oTo3vM0Uk+Jq/2cRnhK5yXpDB
	 0JcdsF27GxEmlGYl7B1PDVjyxb+SiwIpPjwXO0WHro5rKiTcyOwoi1P1+CNYYErW2Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=aD4VNlBSOtQVNhM4TiqOrc6kj4U+zONyKATnq7u91Yg=;
	b=xtNXgtjZ4A10ttF0lIZ3lGPRc+BNajoe7G2q5FwHDeSMtVYEp8X7UcvKznNZzSe3zG3W
	 D7hozmPUxhER73Bo7c3fDM5OHNf+IR4r64Txrb9abdt0RoHpMcmUbgw9d+4JbwhRYIBf8
	 /zP/b0UhTN1c9Bog0hIL3OGMJTiBAfhy1DJE8UTszG1ghqWOu1/XuoOQG3te1iDkPpI80
	 j896lxFO1dHPAE/7/suyv/YLCGTQ+Dm5+5bphOor1HtjPFFa5RdyqjsbIcMPc5nvHYfAr
	 xwJ1i5DtfcnfR6lJ5YadgROMKt6t96L6rE94ItOgxrLjQ9JEWMNNRtBYuXYAr9gmZgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=RIFiB6nV;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 483AC606A332;
	Wed, 16 Dec 2026 16:30:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 483AC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=RIFiB6nV
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jqKCD5PYczlfhPD;
	Wed, 16 Dec 2026 16:30:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797438615; x=1800030616; bh=aD4VNlBSOtQVNhM4TiqOrc6k
	j4U+zONyKATnq7u91Yg=; b=RIFiB6nVGMfORtwUTnMXytaXeNERLMOUyUOGQXLW
	UXtf/rWUT+ZPpAzA8LCc1lNUGu6KbyOPjNADFV4XaYULo3xG20VmKIEkQxTOHUUX
	CSN7W4tNLgt+X7xmDf+QuBH4Qc41GOu5XmInPxiERyixJQkGdr8QwNZzIS3ia77/
	GD8cT8vzFXC/MaevlmHO5Y0xYp7aDtShsHFl+SXsol7jQBFIktj9ooYLxqqd4tMv
	NtfU3t9izDnn4834qB+GGx3puuHu2oOBQao/c8C6RR3iTkxNeVX+HiMCrWh8w3a3
	HvKogpS3k+hIduG7rJM6XJGRALXJTw0EbdmXz5F9Qqgoxg==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id ozCCrQtkRKQ5; Wed, 16 Dec 2026 16:30:15 +0000 (UTC)
Received: from [100.71.29.13] (unknown [104.133.198.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jqKCC1fylzlffvb;
	Wed, 16 Dec 2026 16:30:15 +0000 (UTC)
Message-ID: <3f268352-bc69-4ce3-8e80-db32a7a91a2d@acm.org>
Date: Wed, 16 Dec 2026 08:30:14 -0800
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
Subject: Re: [PATCH v2] block: partitions: avoid overflow in the end-of-disk
 check
To: shao.mingyin@zte.com.cn, axboe@kernel.dk, linux-block@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
References: <20261216192459908wGDJ2aNYdERp5r7GmcsGG@zte.com.cn>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261216192459908wGDJ2aNYdERp5r7GmcsGG@zte.com.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 3:24 AM, shao.mingyin@zte.com.cn wrote:
> diff --git a/block/partitions/core.c b/block/partitions/core.c
> index b5c59b79ca7c..8dd97cb3d64c 100644
> --- a/block/partitions/core.c
> +++ b/block/partitions/core.c
> @@ -533,12 +533,13 @@ static bool blk_add_partition(struct gendisk *disk,
>   {
>   	sector_t size = state->parts[p].size;
>   	sector_t from = state->parts[p].from;
> +	sector_t capacity = get_capacity(disk);
>   	struct block_device *part;
>   
>   	if (!size)
>   		return true;
>   
> -	if (from >= get_capacity(disk)) {
> +	if (from >= capacity) {
>   		printk(KERN_WARNING
>   		       "%s: p%d start %llu is beyond EOD, ",
>   		       disk->disk_name, p, (unsigned long long) from);
> @@ -547,7 +548,7 @@ static bool blk_add_partition(struct gendisk *disk,
>   		return true;
>   	}
>   
> -	if (from + size > get_capacity(disk)) {
> +	if (size > capacity - from) {
>   		printk(KERN_WARNING
>   		       "%s: p%d size %llu extends beyond EOD, ",
>   		       disk->disk_name, p, (unsigned long long) size);
> @@ -560,7 +561,7 @@ static bool blk_add_partition(struct gendisk *disk,
>   		 * example camera firmware, but we limit them to the end of the
>   		 * disk to avoid creating invalid block devices.
>   		 */
> -		size = get_capacity(disk) - from;
> +		size = capacity - from;
>   	}
>   
>   	part = add_partition(disk, p, from, size, state->parts[p].flags,
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
