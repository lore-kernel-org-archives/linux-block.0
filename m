Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584428;
	b=OfVAnLJiJHMkEwpe9uEKN/gHwb3ljs6wcOwS0UreTn2ApvRvV63r88tcE4wzTIB2tACu
	 BQwXx1zMvcw0B1cjk0yA2X7Sv8Yfxb3H7JClPJKs9oXLclyvXpPCkgL4HZwArPeuoJzGr
	 w5Dj5BPg73OFkZ52hB0B6tvA+xEpTph+Ria2f21Wd4SPHfdhCZuN8qdso4NosVYtjh02O
	 e0Z0EqaveBKUHJULLp1LUlRQ7w0cbDfwCS7iLN4eTmi3Hi7aBGsl4pzLdmwZOHJmAS1gp
	 HWh7GfTQ8WqT7R3tdYLUeKlxvtvIzlLKrHU/Jr9MgAaTc+vBqKYVg8Wsyza/VTxW4wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=nGsr8qHWNWc7NNuI7+f5P6EWwRWBv8L+sF24lRz7DfQ=;
	b=t5KEfcD9Qb/pndwsSnLtP3bisgrvJ/Bz1KCf/GYx8FQ+PZzTxVMoj5GPSvHkGcqYfRIb
	 MPHEfi1Kzrfuj8PEi8BtzmtGgNEF77EZxoGSEKNy6IAhcMeUHCa51RMIxmUqjtPSlEeGQ
	 N9GQqaz5VX5XzDlo8eVkTsemcFIEtPBxNoPSfnS6CZzmtFLdE8CcZPmwOB0uhR2wxpzpJ
	 4YegwTkKus8s9hbtHj3AALkqprH6kYp3LkT/1NHboDrj5kNmosNuKhKDULYIav9tN7XmG
	 ZfBbsgV35xprpA04AT0tkJ7vehybyxa2enQIXk4QC5kFSki/weuuuPwST2tnQs2czpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tp9VEGJd;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2790606A31F
	for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 22:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2790606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tp9VEGJd
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a2a394335so8769026eec.1
        for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 14:47:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798584426; x=1799189226; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nGsr8qHWNWc7NNuI7+f5P6EWwRWBv8L+sF24lRz7DfQ=;
        b=tp9VEGJdClaaHIyAe4pxtnxuoHXdnY+rSAS94AAXWDG+o+QO1nbgjSKeTcSUygqsPD
         aXF2r6hdXBpG/kVbZxQluCWBXCo2tb/td97Md6W6kbtmXMbUn8W/SKSty8ym9JDRPgED
         M8BbewBGV6X8wgnkR/gMbNZcusLCJSqUIgtgm+5VRyLw11uoASXlKLT//YYR+7HlVh4Z
         ALThGl58Uy9yoJ1OMGrhOupLoLqREnYye4BeFtLsujdu9mzO39KzecSB+a4nGRkpispv
         m45XEmeSUVF3nbbL9tePARzKkam6icF9VqnQ9yCLrqZICNITkEMOxXZ+HxEZDIPeh4xo
         NluA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798584426; x=1799189226;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nGsr8qHWNWc7NNuI7+f5P6EWwRWBv8L+sF24lRz7DfQ=;
        b=up09zDtTR0SecQczjR5x5tU5GA8UKR7pg93oLaCjWsTr3eUa6iuwIJ8ZRY7lNukl+x
         lGPXgLd1cl/bkUXpnqA5AlDmncaIj8n10iVKlLSGlFQxQFLzmpmu0HxupSZVB9RBYg1d
         qm14A5sk9q/yiJD0kKK8NRTGDsc8MPBcDcbLGlpVhDwvc31CMdfBHPGPQsQWTuUMZnIQ
         UZVhnATXgGPDK7Hv0g9W1H6ba/c+2F+OFp7cwCQMGBvXv8gcm7b4z/eO71HHOfkXjcW3
         oJSwaPcMyMSuTebd9zAvA3HAVddWRvhxt5QHjDI2j8lLpGePEuWkGuYxKbSFfKq4zivt
         1THA==
X-Forwarded-Encrypted: i=1; AL+hErHgUU7ZY0UpeiFwLvDp76KjSh9eGXF37DukTnb8t0oSg3Pxb99h9mnADA4RJybiUGJi5eESFW9Yy3XI9Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uFlW7k3wgtcN5JmQIVOyNLYEQaCQf1ZwJomColpaBEToNZl4Vvh
	pswQXbiXYF693IgnceH/p45u3d3ZbhVYaVTVuZAeiKSiXLMBqB7lCPf/kkGoEpJDgXI=
X-Gm-Gg: AZFdTZd4dr3s9XSSPTus06M27dmo5E63LcFlF43+srXKppnHy/jqRK9W8Gp15SsoGj/
	yks7X5551I5i8mPEmJDQbrc7vBcNcgRF5ho4GY0BaVbDzgKbtuTPX4N+oVtLDN+MorRAjOStMXI
	kxrhWU5eWHZ7F5KZjeA28RUKAxzouznKTX/k6Thpbyww3a4xga256D0bCz3QeOQWFqtbWjQwp6s
	BjHY+KB8m9p7uQpcpI55iJ3ZiuMbZ+238glV/50s5PEJ+yC+ZrLg26sAE5nF2DyBqy7/+oaA50S
	LU/maeCpe0Xw5B7/vGy9kK6/pf1nKFroLjMSLSl5Wx6WWp4NZ+O8H2FnKcFw69wYQ7QZTSGPLam
	wbF00LGg9nr8szdVckBzj/0GlIliMjj/fvUlFLpjbm0VyzrlbCeYMRd8gbcgUDnzxfYlZMcNdZo
	7xPvmUrfcX6daMpA1USJ/HgHY6UTtN2H16VGa4NbK96g6e9xzvd+7re/ko6Y6/gUT+G4Hnbwr7s
	R1kEFOJby14bbULpDXn0UhP8JUqpIwQPS+1+/zVdXmky2RCqbci/MO23C+rfgxB4Ah7lbqaetaM
	ZF6SfkfmOZlWjlyhAUXl0tKmvqRLpnNvM9UmXeHP45pVTzVt/m5AmggmB5skyKXjvtcmF72tOjz
	vRDnTQvLrN7GZMopWCXTFqadAsWDQkKWt/aYwKvG1MqDTDQnQJGbmcmkvYzvvGv3Ccw7QCVNf
X-Received: by 2002:a05:7301:9f04:b0:389:a368:7ef6 with SMTP id 5a478bee46e88-38b1822f399mr34817480eec.8.1798584425982;
        Tue, 29 Dec 2026 14:47:05 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm78491187eec.3.2026.12.29.14.47.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 14:47:05 -0800 (PST)
Message-ID: <b80b560b-d5a9-4a24-939a-6f5e4b8800d2@kernel.dk>
Date: Tue, 29 Dec 2026 15:47:04 -0700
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
Subject: Re: [PATCH 1/1] cdrom: Validate MODE SENSE lengths in
 cdrom_mrw_set_lba_space()
To: "Hoa X. Nguyen" <nxhoa96@gmail.com>
Cc: phil@philpotter.co.uk, jay@artiphishell.com, linux-block@vger.kernel.org
References: <20261229195717.1077-1-phil@philpotter.co.uk>
 <20261229195717.1077-2-phil@philpotter.co.uk>
 <fc0049b9-1ec8-4856-82db-03629bc9850f@kernel.dk>
 <20261229224347.82738-1-nxhoa96@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261229224347.82738-1-nxhoa96@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/29/26 3:44 PM, Hoa X. Nguyen wrote:
> Hi Jens,
> 
> Sorry, the commit message seems to overreach. I can send a v2 with
> just the bug and the fix if you'd prefer.
> 
> The same clamp is already in the kernel though: cdrom_get_disc_info()
> bounds a device-supplied length against its buffer higher up in the
> same file, and 3d676e458fe0 ("scsi: core: Validate MODE SENSE lengths
> in scsi_cdl_enable()") landed in v7.3. This does the same thing.

I don't object to the clamp as such, it's just the framing of it
actually solving anything AT ALL is entirely wrong, overstated, and
a bunch of LLM word salad. It's an example of something that should
be a one-liner patch, and 2-3 lines of commit message.

-- 
Jens Axboe

