Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798586405;
	b=s3BLNuJhj/6JJf54QM2i2y9ns6fRgKq7LEYmGyX4W8i143Q9CUH0Dt4+YEIE/dOa0LjV
	 n/jgSQEWxYvIxynpJ6cTphOstJdmtf8j3geMIjDydXdR4DdbNm9TNraG0iQh6im2ltoS6
	 jfsS3+L7OyjRahWJkM/326tF/tRR/Hn+gf0zM3Xt1qZ0vybZqAgKlwUI6RU8zEkaXwMkQ
	 dAun3ZID+dlqU0W4hoxVZwGpFIgvvGYRjDWNeKBRGTodQRJq9sLd7l19QNL9jT26EtYH9
	 bQIhsxdTsuQYGcHMmaErPHgCj7RCkCd/aAU2yu4B4DIZEClvD9KNGC41/Sgj54SEQyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798586405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=3KrIAfaPUMvAO2yivVm8bRBJ5VMKyrQ7Vd1X8jzF1tc=;
	b=xEgLadRtnePuRS2B8uPY4MyI/i1M0dZoQa2ZgStImDFkMoe6yLbFz1EAn2HQvLWis8NY
	 BLoyJhDjSARCGj8+Zx+IjWTGjiRT3z2l+U6rS/cxIi4ovcvXM14hQs6E/zr3OHkm0dyK6
	 9LJ6wu+7+paNw9lL5Rd+x+XX38ea+AbiLVez2QRqL/Q+OUVnTUFfIRjgh18+MjY6BX3RB
	 4Cbz56FkuVeW7QAAQ82gC5D07jytR3/xt5DiWPZb5wDVTWdHh8GaV5M4UpUtzOtiEv9B8
	 IsGKszyTCOGoLT47zlEL+kdqfet2ISjnE80KCgedNdwtFa3wqB+ka1InOLJx3ZUQ+hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=EsAxhLl1;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F497606A687
	for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 23:20:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F497606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=EsAxhLl1
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a3a7cb097so12552411eec.0
        for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 15:20:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798586404; x=1799191204; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3KrIAfaPUMvAO2yivVm8bRBJ5VMKyrQ7Vd1X8jzF1tc=;
        b=EsAxhLl19UEmfc4VYy0CGb/z6vKladXQsyl39a50tZhjY6mnIyjNls6fToCS3cZv0X
         Q77IzmKq/zE+TizzWgOOAiOgh9pEixarU6LhYCpud/eILQDZQsAGefSnIQzH7bW8rIGp
         lQfq6y95PdTwEeH3BnUE0Om7sKkO2+Hn6235Ogo+i0IHacIl7rszuWiBTQqYyNHuqUlV
         PG/hzrggsMffqGuafLhbbWVTV/Hr/0NT8rNpuigLWPn3c1rPHauCFMlwYBFTdwImjVz2
         GxytIjwFir6w8NXD1m1w/eork/+paAW1aiUGbW1RohjzVyRJWiq/ateIq32Zwk6rWbQu
         LA0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798586404; x=1799191204;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3KrIAfaPUMvAO2yivVm8bRBJ5VMKyrQ7Vd1X8jzF1tc=;
        b=uSXiwTQQ4B9jvOEDGe0dX+k0scAN3oqgCkrHKkZg3b9ydLwf90ErCd7zhozlUYk8Lk
         kb+kynlLsdiIfLOtRObZg14X40dhswQ7shCe6hL2RGt6r1ojaYwLYh7azaBxmQGms7NY
         jLliU5fd30QbMNzf7YIqH2Oa77raE3HfGsmXufecF8UIpDdMSwHtoNuCYYG1r77qAar2
         D7QWK7NPcTJA1SwgyvElFK1vz8pslwY3TSkO9/fbKDRazRWHZnLFWbYjvU6UiCoVE7+5
         sTOtyA8yKh/htoZaJO84tpMUUqsxHHFL7poZYOmVBpVyZPP9lfio7Sv9vSvdUyfm6BYy
         Iq5w==
X-Forwarded-Encrypted: i=1; AL+hErGIngJGrRmvPYV+PxIGXYIkUVuNqDoNwqDAXE4BPoYC0UbabHVT5z3ntROjyNHW4iVOHakkYB+yahGgZw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFfEHCfJW2CVXUQZ+TQm/9b4byAgyPnPLf2+A7BP2vKEftR9eI4
	tkfFkeCWYzbw5uzRTmCElnyJVuHFb9LhYFaQyf+UqklmpBHnGETftF0T/j9HjOnuoE0=
X-Gm-Gg: AZFdTZdkEgMrlvl9lGJWLia6AJi9aCgTpYlLYNLI11mxou7SR+TNCv39bAQCNkeABOx
	cVmoMqy0YgrdojLgc5EyR8fNJRDwqTOD/ls47qwMFLMwrhmbJjc2XH/0i21n+ASDkgB/EOHOOxu
	PfqQnNm4WV/ig+uW4XIhVBxU55AEn4xSqRLKeZ3bCcRRNN+sdkYpEfhw3qjdbzsP/Xmls1C7QKa
	JSbqMomKuwxxbz0W9pawHSV9kVVvjRII5XPKOzQXVw3SvtVMdzQvxNpSncfdRGVSgn4JJtrGHHa
	p88CuaSDqJgIB12gH9m0V3Q5qlGHxmIU+NXVbqccrDmDh3dvfoBelQpoLikaZWTwbhAj3MIq3E0
	+WsGY04LrqDz37WcJ0sRAz3KqwHBHDalrj/UDWIWpCNa/ofR+73/94HKYBtfeDP/ViYncQjwz0g
	ilc7EpEa3TEakeJQHMGzOr8/61SVcvcTOImvtt23MHWpfboA3Dvd9J5frA7R8sKWzwTLLvMi7C/
	mo/77S7GI0pSijEKors2mcPCQQUsB/HamAmoEu9uQh6DEfVVnnPe68f95upRql3iLVG2SW0907D
	eBWcWyL+Ou0DTEmiLRZO336gnEdYaG3Xh5KAVkLViYuJlZsMicgGNva9koTELbGzIZkBfJcmKyr
	0jxucLag2S/EdzPhqm+uBYK1GZzs/07lwwqu9VJ6AiXCPuC5tFwlxrjvVVZgGvU7BPwwzfMn6
X-Received: by 2002:a05:7300:fe0b:b0:38a:a795:b881 with SMTP id 5a478bee46e88-38b278b2660mr34315678eec.14.1798586404366;
        Tue, 29 Dec 2026 15:20:04 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm38490331eec.10.2026.12.29.15.20.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 15:20:03 -0800 (PST)
Message-ID: <ae843cc2-e42f-4b83-9a36-ac7232a101d4@kernel.dk>
Date: Tue, 29 Dec 2026 16:20:01 -0700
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
 <b80b560b-d5a9-4a24-939a-6f5e4b8800d2@kernel.dk>
 <20261229230908.82738-1-nxhoa96@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261229230908.82738-1-nxhoa96@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/29/26 4:09 PM, Hoa X. Nguyen wrote:
> Hi Jens,
> 
> The measurements behind it were actually real, but you are right
> that they do not belong in a commit message. I also claimed more
> than my own hardware test showed.

Like I said, it literally doesn't matter as modified or malicious
devices is not something the kernel cares about. At all. If you
think about it for a little bit, it'll become clear why that is
the case.

> I can resend with the commit message cut to 2-3 lines if you want it.

Up to you, it's basically a non-issue in the first place, and not
really worth wasting any time on on my end.

-- 
Jens Axboe

