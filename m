Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798581859;
	b=LtgDF8JiwJgs8vks0E8aTETqx8RMJU+RNHRtF5vYXd/oNoisMV9WFXQdM6jvzqCRhIlJ
	 d1v+eUOPh24IGFKcD+FtYsn0UGWJd5657/tmIiPXAstrvA1AnO3Ns+KzsJAw99llIrMlG
	 vmQiZjB/snpM26lXDeAsAfZl1gpfbAeODG6GFml9BCeeB9CbgkvoDufcgNemRW2NWV0uB
	 TL7wY1IgLSf+7iXFEjj+NuDJeXXSWn3L3wkEVD7fPNvFAEKEPLPHOOTgp57/Sl4OlPjsi
	 DAqjji5uo6J5DfMTiIQHFCFaaNajvYvmvafjtQd2ZTd5iaLhC2nDVOZqZ59df06oZXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798581859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=/kqUOWiWiej9sjMGnrSwKDyx7PkAghdq8Xt1r4daUhg=;
	b=slAH1GITeRgCHCT2Xxz6XRQrrrYJYpvHQ0R13wsi6kM121xiyoFmrHVZ0FBuKIKS4eBB
	 5S9QNFQjcbmjVVLDyf+e6/4dpsbf4zqmn2s7mQKcGPBshewZUN0Q3qG2S2kp5Is9T+dFK
	 fx10Xgrdk11hUpv5a5+Q0ZpSnWOvMtv6l+KJ7YaifthdxF0LQ0z7x7tjrE15W6UGoCzDO
	 egu8y/VUzi7OvTV9oaF2MW1nPglUCxf0BVwVI6uGD3d2LpY0v3An22iaTE6NjCW28/52F
	 i0q2Omr1rMjuYh7oQbfRnP5oojrZ0R4MM1BPBGLjwp7AaWBZdycyLiJHhmourey+IGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=lMN74yGH;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72C6D606A31F
	for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 22:04:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72C6D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=lMN74yGH
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38d1f92f073so3530308eec.1
        for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 14:04:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798581858; x=1799186658; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/kqUOWiWiej9sjMGnrSwKDyx7PkAghdq8Xt1r4daUhg=;
        b=lMN74yGHQ/zd+BEazQ8IsTSCvQ7eCWtpS9X5HSYQa/Vb1Tzlypot4hqkp9scr0C2+G
         9b3XBLbl/oXU0RMDY49s+wLzror5E4o1kdcbGirBw/ufLp4JCnL9fuq7aw65I4GfnNwt
         I1z9jP1scyezswrsiPF+vh5KYP51E7XFpCirno8t8faBKh24q+X/IjpHQAM3Wj6q5abx
         OW7jxnx5xB3MJ1idhb3dcKwqGIHAfeRRIzyUHikKqpFX9uNlVbhGQgUL92X6k+kTmT2W
         HoptoGzMaKFDLQyTkX/j54IDgtzK/cEz5oBZazprP4P+xmCi7siOw/pvbm4KOfMqepbr
         LqhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798581858; x=1799186658;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/kqUOWiWiej9sjMGnrSwKDyx7PkAghdq8Xt1r4daUhg=;
        b=IZXnbQOw8UQYYRZ/7blhHjwZjjdgoYMR8S4LljL1p3vrtkmR6J6PWdBah5h8VJmMTE
         ctlmZmHBZBD1up4L9BmvHe5Bj1W1tdHZXT44vXUpILegFeOc8mrn2pAC7NfXnvzWzi41
         e4PrMAiSCWAy/nbTiyVNRO+DHo3dw2w40EQUOx7sVAOWdbwD+iW7UuhHDnyxyzbe2kBf
         gD62ihe3YG6bVusHEwSoBhjGvrMmagOo/P0kru7/+CPtgKFAPn3shF89qRMlMi7lmwRX
         v0zPYJZRI6V1fEhJu+HYhe7wvgy2gSrPX53cQZwuKzfs7pTYhDBLsn4X2m+Rgdpn7wp3
         Ehtw==
X-Gm-Message-State: AB4q+uHwUaNCoVOi0H/9H741F1A5hvQannszwuXqOfqgULuXD4qKH+Sg
	QjshYsZV2McuEWSRrQeSPy26dMc9a+4s9WawVKVv5iZd7biYgdDMzwWzMWtha2/xrKQ=
X-Gm-Gg: AZFdTZcn7zom/BZzqyW9jjZY0HuP8WAPG8US1skRtJwAv778IRN6J9LfqKVv0zFrfnY
	II6pMQj+vV/f9Hk53gmkevOt0hSGboTZ+MyUihGA1flT34oMkkrhh6uJDWWer+S/rtjdL/aAidF
	LOadNpPEkMOEeD7ZFiA+LuswAtnLuDNOomppTDgmPNUF9NB9kjo6BuPsijGxae2Ax98ahUXK4xD
	ZY/q6OqmGlY9Q5vS+wSI6nUBxokB59UxESmlLnjQHUyCt0M2ZmGFOlQQRroXFrSts2LcRVzGGUM
	RHG75sRWbIUccfHJoPFUBCoYANaUFzgqO2KftibQ7ft7yTWA0NESV0j9C17orFeE3alnPOXw3V8
	R3LBnqBpbff4MDz4jzmF3GK2XV4CV/5RP912NjWRjKZeR4E3O2ysZV2iU32uDstKV61ziBYAZfk
	FxOb+Inc4wCNLxD0zaaeMJrzuIlB/syY0uyNZPkt6eCfQ4qEIG2z4Zxj271mSS5DTxyo6ep6p81
	XsKt9kFfYbOolZ6LSGaAdcUGq93tdtF+ILUjwZ09pfF2rqIZ5TJTR/JCXCFDJzHqZ0E6W7qwy95
	RPpTj19bU/1Bedswm1x1AtKsapNAp39XdIAEn4WwSvkVk6Hm6YqMrj1ft5Y24CeNrHvi0kMD3uD
	zGISwR8sCvJ9fV+IKma2zv8GbUdDjwzPWKXNu7qIdYVRK2q884m3ComHJaGdiy4Hkctf08Yw5t0
	riehImulaWIthPVL+P3w==
X-Received: by 2002:a05:7301:607:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-38b27a6d4e2mr39875180eec.11.1798581858490;
        Tue, 29 Dec 2026 14:04:18 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d372e570esm41708582eec.21.2026.12.29.14.04.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 14:04:18 -0800 (PST)
Message-ID: <fc0049b9-1ec8-4856-82db-03629bc9850f@kernel.dk>
Date: Tue, 29 Dec 2026 15:04:17 -0700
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
To: Phillip Potter <phil@philpotter.co.uk>
Cc: linux-block@vger.kernel.org, "Hoa X. Nguyen" <nxhoa96@gmail.com>,
 Jay Vadayath <jay@artiphishell.com>
References: <20261229195717.1077-1-phil@philpotter.co.uk>
 <20261229195717.1077-2-phil@philpotter.co.uk>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261229195717.1077-2-phil@philpotter.co.uk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/29/26 12:57 PM, Phillip Potter wrote:
> From: "Hoa X. Nguyen" <nxhoa96@gmail.com>
> 
> cdrom_mrw_set_lba_space() uses length fields returned by MODE SENSE to
> place a byte in a 16-byte stack buffer and to size the MODE SELECT that
> follows. A device can report a block descriptor length and a mode data
> length that are both larger than that buffer, and neither is checked
> against it.
> 
> The store then writes a device-selected byte up to 64KB past the end of
> the buffer. cdrom_mode_select() can send up to 65537 bytes starting at
> the buffer, disclosing stack contents to the device, and the same
> cgc.buflen reaches scsi_execute_cmd() as bufflen, so a residual reported
> on that command zeroes stack past the buffer as well.
> 
> This is reachable from cdrom_open() -> cdrom_open_write() ->
> cdrom_mrw_open_write() for any device that advertises MRW write support
> and is opened for writing. On a desktop host a removable-media
> automounter supplies that write-open, so no userspace access to the
> block device by the attacker is required.
> 
> On upstream commit fe6ff8d5d675 ("Linux 7.4-rc5"), a build-specific
> QEMU/USB-gadget proof executed an attacker-chosen command as uid 0 and
> created a UID-0-owned marker, with KASLR, SMEP, SMAP, the stack
> protector and IBT enabled. The same chain was repeated against a
> distribution kernel on physical hardware.
> 
> Reject a block descriptor length that leaves no in-bounds byte to store
> to, and clamp the MODE SELECT length to the buffer. The mode data length
> reports what the device has available rather than what it transferred,
> so a conforming drive may report more than the 16 bytes that were asked
> for; clamping keeps those drives working while bounding what is sent.
> 
> The issue was reported first by Jay Vadayath, and was independently
> found during security research at OPSWAT Unit 515, in an audit of the
> device-supplied MODE SENSE length fields reachable from cdrom_open().

This is a lot of BS in a commit message - linux trusts devices, if we
can't trust devices, there's little we can do here. Fake devices or fake
firmware, it's not in the threat model.

Also, good luck finding a mt rainier drive that isn't 20+ years old, and
actually still works.

-- 
Jens Axboe
