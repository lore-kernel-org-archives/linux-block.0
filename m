Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443912;
	b=lD8khvAJ8UkzTulRYJquREv9YUaF3hAR1h1dpNEdog0LTyk09ZgRiiJbosdem4LOrLaR
	 5zJtxaTHDgGdrcrmxo//w8DCppcf18GmO6N5CF91+bOHvXalqmEXG8MJL265IRD/XTWXn
	 bvZ/ukMEg1el4dYvRyKh6XjAhslkCdESf05jp2/FNikhVKPGuOTOxEFHQeld8hQnoSk6t
	 KCPn98/sSjnomqUTbNTFqtecOtr/xtr2F9Yiyv8WHQE7wzdTbE5NYT8upyeKYJT/o3OSq
	 uWG0f0PznSXHISVSJIXlzJn9AYNhHtqmInRE4jC0oPcebucfkGTKkJqkZZplyg5mtfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=SxH2X9e6UcwX0HFyeX/ELKifDdEnJIi30h67Pvc5wew=;
	b=VkXNRhSxbqMgQTTBS5mZkNRZnCc1NkFA55Ay7dhg6JirKYteGfqvhQf9CIh338wq3IPd
	 XDIN5wnbAi8DffOEsAJlIYJzdaG7yotpq01JIuWsFnUPE3gm8iw+Y5QHTVDs9tnC7fZ7F
	 shquI0C9ANoKaTICkpHPRHpuHNfGXSfJvJtmVJkCHLtV9P2oszaEJzuStDIrCVMfCRhyM
	 ioSd1rcMELNYLTZZPO4S7+EyIACytQ0prMqC2n6/xO6sUmvRpBBPGBdFdikoPnFRadF9M
	 kBVuCXpLVQLxU6RMsJF84lR9+fZE9EV2gBlfWHo92awSD4Ru8PJ4pEef/d8ND9QVlgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="G3mQO/yM";
	arc=none smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C88C606A33A
	for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 17:58:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C88C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=G3mQO/yM
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-49429181ce9so1376344fac.0
        for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 09:58:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797443910; x=1798048710; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SxH2X9e6UcwX0HFyeX/ELKifDdEnJIi30h67Pvc5wew=;
        b=G3mQO/yMxErR9tvZTEK3mvovK0yjhq5YTYOVFWupvT4AhcH+ZGnM9m9HWSEzfTNSad
         9HTZzUQmsyR18D+oraply+jRSapStuSEcYyCtIeWgnZgfhbGCZFe/lbrJN0N1N9qmUcG
         Sl/JKMP9Ph9sByFnUAFLdKOCfg6gitZ7uijphti6u9E0Y4CTcBlbjeNNGoVWJSQkpuuW
         7XiElOm/aGIqNe+HlvCbmjTPCfW9aJUfS9F2vFTeO39S2vMWRopEhFkxSdv2z5tWXH4H
         slkOAnFaXhDMoKKidOb3qQU8PiTiKJEY0vg+KM/a3payaSHQ574+tnEKpVLFjfvgqElm
         prGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797443910; x=1798048710;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SxH2X9e6UcwX0HFyeX/ELKifDdEnJIi30h67Pvc5wew=;
        b=Z6qnWI4rCzb9TmuCuYj8R5AxQver5ZNEcmwpY64kU3efAW0x8DxLc5nw1MISssotj+
         3A7BX8YXyhwZzLUETMPomvvsbcFr8rY1NK15BE0bgTVrd7dnVshL8+IdqLy9jhAdmrr8
         IYkJDAM4O0QBhDIwUX5Wbzn9UQElskKFLWcqt7k39LjMauKzHA6g+h4Mj+hM0d6s1RlG
         O+KscROmGyxOoLGBhlPmzbThovjbAxUT2GWpJkO4a8Q1HEnpux3anaM4fKgIlCiNpgfB
         Bo4C463pACGEWZIgxyPlsqBWsZDU4THLIqpqs+ZlZNfPC5Qy8te5uFy+1AeKCFlcG+RO
         ioRQ==
X-Gm-Message-State: AB4q+uELn5xFwEidRpTce23nzyTtAR+WAGbMbBZBzkJfMf9JBIQsE4xA
	auFcle93VPeo/jH1MX2K7Jc07MQgu+k+xbpTka2WumBlMv/JFT5Cc3TOJWh9/o1q3J4=
X-Gm-Gg: AZFdTZesJahSWo+/I71Ffg2oP7yDMCD8prCLYj5PlWL2Bhp6bTGw2Z2UB9EU+LWrKbl
	eXypqAXgbv07PUJOiSSZcmfcy5Tqofi5yuSv77g46j63V+KyBHc/EaV9EpYjoJC1FgPnYjZr2mr
	27+Q0TGZTK4aYgMykm8+Mz048jGTxgwt1J0v+xH3aKjrydDRTPu/POJtiVyU1WKMom1QG80u/6Y
	11ioKXlLeFl6dI5JK+RwkiJIh4hzVvTl52MXm8L+hfUrDVrduibcpVbWykw6jbbYDiuno22OwnL
	l/vP3VAwj1NDnOFpacJ7y84UhObqD/L4nDHrEyLh1S3Bh1Ro3tJPMKWsNhqMtUQofq8TPZd4YIg
	ZExKSgf199klANoGCORYoqR5VvvE3GBcPuMU783sbpxhRzGugfItZW3yuu+t8EfkxpBy3vUPVI5
	j0gNS+dZ+FRti8xu6EYNdDjVedU9QpLJ77mRERcFmD34g915Eq99wQRFYY8f1YP03ljsXJHajQV
	rfbOD6EBjM7c3wUrW6SrGV3StC3onUoF5url2aFcQd0JmkLP70/d1/lr5z8eYeZjRb27plb1L7e
	/5Np1NlLDRznnsRDNAB5GUjW0aJvsAQL3kfAagyUsStr8ew3NTtu4yGDogMKLuWDY4ahWbJ9CRt
	pFLlYUp9DmWjPdL21U5NzGcI2Oc1qtYXIE0BzgBd3mIsnR1z2izQmVm2EFKa+yu67a2tPfw==
X-Received: by 2002:a05:6870:16e7:b0:4ad:2386:45ca with SMTP id 586e51a60fabf-508c4ac91a8mr3518497fac.55.1797443910380;
        Wed, 16 Dec 2026 09:58:30 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bb318634sm5199685fac.8.2026.12.16.09.58.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:58:29 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: linux-block@vger.kernel.org, shao.mingyin@zte.com.cn
Cc: bvanassche@acm.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261216192459908wGDJ2aNYdERp5r7GmcsGG@zte.com.cn>
References: <20261216192459908wGDJ2aNYdERp5r7GmcsGG@zte.com.cn>
Subject: Re: [PATCH v2] block: partitions: avoid overflow in the
 end-of-disk check
Message-Id: <179744390831.353962.7697704470905719077.b4-ty@b4>
Date: Wed, 16 Dec 2026 10:58:28 -0700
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

On Wed, 16 Dec 2026 19:24:59 +0800, shao.mingyin@zte.com.cn wrote:
> blk_add_partition() limits a partition to the end of the disk, but the
> check computes the sum of the partition start and size in sector_t. A
> parser that reports a sector count close to the end of the address
> space can make that sum wrap, which skips the limit.
> 
> For example, the EESOX parser derives each partition size from the
> difference to the next table entry, so descending starts underflow to a
> huge count. The partition is then created with that count, and
> bdev_set_nr_sectors() stores the shifted value in a signed i_size that
> turns negative. Reads on the partition return EOF, writes fail with
> -ENOSPC and lseek fails with -EINVAL.
> 
> [...]

Applied to for-7.5/block, thanks!

[1/1] block: partitions: avoid overflow in the end-of-disk check
      commit: a42e181ed4409aef0b6d237b733ad2c1d31dc73d

Best regards,
-- 
Jens Axboe



