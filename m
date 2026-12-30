Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636981;
	b=DOQOcpcUTDvMCk9EzYdMm8u7d7OcuxRuXWZKm3UmRRrMS0S+FB+itWVJLT4Q19NkNM9/
	 cNsVbCMQudqzr1lTUCiwz8JCPaFQQy/DGmzVs6+2wyyqoyaOR0dYp8IvRKPwwoYgtqz8O
	 y+GQY0R5t3SreEcLijNwNizI1zZtJN/4CWlqzzqI9XV8p6tjP3pDFc8qkqaqN/HfRVcz5
	 8ilv0JmU0Pog3TlY6g/0kCLPr60mGUSdGDqkSAXaMQ3BjMG1SXbhaW29RtVqgJ9GoxdGS
	 Z9BX4oBqig8NBBNAf+U1RPIgzvg1ODcy2i8pKFDr4z+U9fyOqfP5GAbqJOjze75IiRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=x3rNWwBz2mmLuXP12FNAkViXy8cHds/GCQ8szDiRmBM=;
	b=NvKAr3FR8fK6m8V3AQpCgggiLe4J4CoD9veYqKYCFIKMyfj4fjzmVrgUEg4IMdAIhLdq
	 RyeT2TQjvyUSbNeq2YyRtvBdQoInfebjFlhYHdMux9g0M1b/+ORg7gOoRNothlK/cB/S2
	 JvWW+KVl4+mS1rIv2ncebqKU8d4MYCT7i16xhookwAcHPdbOrK9t+3GikpChOCEvLTxna
	 WdCUyHJI2sEeznhaqU0n6Q4PsbQaHP7lUi+D6Ut6zcx/hEoG4ySesEJxjTub7merAL1lZ
	 xJAf2M6/Divrq5FSAePujQqVpQPXgflMXaDVQlTtBU28X05ta+psFZ62ho4bY+2rHBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="G18Zv6/t";
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12981606A31F
	for <linux-block@vger.kernel.org>; Wed, 30 Dec 2026 13:23:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12981606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=G18Zv6/t
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b546061d58so1789453c88.1
        for <linux-block@vger.kernel.org>; Wed, 30 Dec 2026 05:23:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798636980; x=1799241780; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x3rNWwBz2mmLuXP12FNAkViXy8cHds/GCQ8szDiRmBM=;
        b=G18Zv6/twXNPOuyW2Yif6lGl2aTv0h8nllZ3zNK27qAmPr6zCbNRYwaBUX+r5rZZfY
         qCsvy55UGeP7XxspbShlOBumNq8sTZLemJmUB6zYYAwwTdoITcmsLrP0IxahclIRY8oQ
         pSOcl+sW6sQEmHrAQRtniD0NoNCU+Fju1sjny6lGqVy5MyDGx9PMRbdSBv+lGuSXAhhg
         f0Mn10ST3GkSl5mWT+9NGs9Rvo81FsaxY7erZaNlNO04cTRgBK9irAouUid8mf5rURta
         sz5Z1lhcFG/CyAeo0gZliCx4M1mtbFsXTX4bCN/4HC2I0n55SJVrUtJYxuCoun8n89R1
         rs7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636980; x=1799241780;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x3rNWwBz2mmLuXP12FNAkViXy8cHds/GCQ8szDiRmBM=;
        b=eTNBiVbmkxdk0mSi8g7mmH1VIeMaoFpSrilM0LF2SQAlaJAtOJRUz0MGWYAmfkIvJh
         uL+JSV6bESZEVAF7gyc57GrtBbrrm7gv+ar8YH4NGm0Hd3J7YcserYzDvX5NH3TqQMv1
         SRTC1mI5Fw8sgaYtPlJJmpwCuobp6KFCjqR+cqNxDoQINPAyDhWBQobxXUZjNdF/SBwx
         ph0oVJPeWsljnPRpfyRIYxRTTl2ELzS+dbacUONFLEG7VVrNRmy5Ifd2RMe2JFNTQFHq
         oyQiI1gyMG1CdtQzPepoY8G3dO91tUOdMbzt/8glXa3tEhZRfsTxZs4fFuZN84k2hXcc
         1bXw==
X-Gm-Message-State: AB4q+uHIZNez6SI5Qh/SNDzuX33o1VXhLSWMuGGC3GhnUnqrlYG5YhLe
	MntDdnaRc3/e4/c+jNb+CkWHfAFWMwEfuEp2EE13lABD22vofnqPLJGEGbZ0oIuNEHTrGmDDFX+
	rkXZDIDM=
X-Gm-Gg: AZFdTZdLt7GzYdi111/6/knPtBHu/ULbP0tm+Dg/CuelJyWYQFKeMStxCmyi2hL+NHX
	zV4HyjbUdyFLZzczU7paG0xBCXmIkttcmQNPxIG/QNwF8bNipd/o/fftupr8M9HyotifELxFBA6
	bpKMPuQjrFjwORGrLhZqPO/o4eukaB5+l3WlYpcy+WdjpN9/Pd5a6jQ7xIVDo+X9jj22jyPXOG2
	4H633k4UynBwtz62B36EErR7+4aQ0UcU0DoEr4qMFpNSSORcP+V71lMUBlDhUfA2mU6orZA6KYs
	bo0gvyQU4uvU2eXWYdvEidRU3WAfiZFL1jQkvlK5Oa7/xp3SH+BJ+6q6Oq+naI0sV0HRgVMsSyE
	eZbC3FRcSEWZcxUAH18ZsO7T62hFk299LqcjhMaIEJVzp77ugM5fY3hWRFUSqroowr2wYQna1i2
	kOgXp2Z0bpSTIHsal0ihL5FW+rQixbu2fXgqbUDVtzQ/2D9aJpaR/pOP9f7m7ha528IwGf1+4SZ
	zALB5GoDlc7WXBxSZlVcvZOoEAwJjdiuCLegTuNUICZUS2D/P5+S5axHX45SjpP/D9rCY7IuRSe
	rnj/fxvkjrmIgQQ3g9hlIrXRAFZBPqNIm5QLKlg1KX6KSB/DjC0bVF7lkofIsgIYUYDJC2umE4m
	tVcskor5NszOQiaZVuqP8xVlPzAO8C5GxLgnVQTJOSZgISjVEwhGdAUEhpV4Jb5pzR2xgtRay
X-Received: by 2002:a05:701a:cc8b:20b0:1b6:2db5:7882 with SMTP id a92af1059eb24-1c9b74152abmr26399255c88.9.1798636980006;
        Wed, 30 Dec 2026 05:23:00 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm89107290c88.4.2026.12.30.05.22.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:22:59 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: linux-block@vger.kernel.org, zengwenzheng <zengwenzheng@ncti-gba.cn>
Cc: linux-kernel@vger.kernel.org, 8209240404@csu.edu.cn, hch@lst.de
In-Reply-To: <20261230-nullblk-limits-v1-1-b3a1166ed910@ncti-gba.cn>
References: <20261230-nullblk-limits-v1-1-b3a1166ed910@ncti-gba.cn>
Subject: Re: [PATCH] null_blk: Reject max_sectors smaller than a page or
 logical block
Message-Id: <179863697914.20037.15031056324524684840.b4-ty@b4>
Date: Wed, 30 Dec 2026 06:22:59 -0700
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Wed, 30 Dec 2026 17:41:51 +0800, zengwenzheng wrote:
> Powering on a null_blk device with max_sectors set to 1 via configfs
> triggers a warning in blk_validate_limits(). The old
> blk_queue_max_hw_sectors() setter raised small limits to one page.
> Since null_blk started passing queue limits to blk_mq_alloc_disk(),
> the block layer sees the user-supplied value directly.
> 
> A limit large enough for a page can still be too small for a logical
> block. For example, on a system with 4 KiB pages, an 8 KiB block size
> and a limit of 8 sectors trigger a second warning in the same function.
> 
> [...]

Applied to block-7.5, thanks!

[1/1] null_blk: Reject max_sectors smaller than a page or logical block
      commit: cbccc8f923723b688a57ac8dcccf9804abcf5fde

Best regards,
-- 
Jens Axboe



