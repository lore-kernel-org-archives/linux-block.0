Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342462;
	b=FiwTgeKx1WsTP2LDOMxxgYNYXAF0k9cjjK2xJnLG/O85Bq/wo7PD1acgJW0AgRnWenLc
	 /92g9QX0Lo+GHSmIlylv0BTRegJx+Eu39aZI9GDwSYDmLBno8qysu+OYJv1DizpsY3NxU
	 Blpnwf4Zk6xWZNgSyibkQ1QxBtEG9HtjO480KkohUsty1U5btNmzVPEgRNerJJlKfYAXg
	 71lQDhdAlHNxo/BKo59dyMtuZw+p1rpk6ViBkl1Xn5ojK9f8C8L5xca5I3XEKVorP6xri
	 laR4uvNbmLn4Mmbltg1YCFzEKoFb0bSZsHcvZCYHU2+QjNLIcrprAS2nlNmzueCvXQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=I4g43WF4qzqnWthAt8vZny8WuJMF1RVqnUnH/DbioYg=;
	b=wlk4aYq/yH2BdL6T9avdqRfSwbToh3bxZy3GgOpmQdkXxNKDpKTB3NGLSG9315HSsvJ+
	 0GEhCEB1aG/It6lOJS50vb/0i7JGgHPZsREQ+UsAorD2x7zLiE4OBhTi5g+mfLTmGVgjq
	 K8QpCygBLXAjohvSPwqlP2kOwfNx1vb8lZ9/E8AdEE4h8E1GsE/CTL8kZ0OOiJ4Z+fedD
	 Zp2kcFUip3vG1ZpeT5ThXPNRBOdI9IhOKSm+oVt2ILRB1U1siCCC13ndvmlX5xnbO3jim
	 I1HumBuW5yDL4yZn01QFe3kcj5P3t6TYl5OOw1griNvZU61BdBOWbLR2zNiQ8GhXxwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="L/25Ro3Y";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 290D6606A31D
	for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 13:47:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 290D6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=L/25Ro3Y
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a18d15c4cso1108375eec.1
        for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 05:47:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797342460; x=1797947260; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I4g43WF4qzqnWthAt8vZny8WuJMF1RVqnUnH/DbioYg=;
        b=L/25Ro3YLyWz3h8DnZnoMcVb1J7CItx+I6mR/z5uMLZIHQX5G64ldT8jJMdK7qYS+7
         bhYXc416UHueDTl70er42VKTpDYOTZDzXhqho1ozzWfL37lsMLOAoNDgN6K8nusIdnEw
         IzoVmHVssth0yIWPjIlGBPIwzP1ecwe9/4pxYYa7iEQA5g4GxhWDnu/XBmZBw5Or/ZHh
         pjT3xxjwztYzpxIKhrsCvCzXwkDIciBYhvAXBwX8sawGzqGVJqcUv4I1H1BoYwLP378Y
         dCxRh7ypRm2GidK92JDGatz3uMv2z+1uXt/AngMaNAYF9keduDlUinG48xSbyEBmtsa4
         y/Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342460; x=1797947260;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I4g43WF4qzqnWthAt8vZny8WuJMF1RVqnUnH/DbioYg=;
        b=MG5GR6fPSptifZxORcQvdne5GuaQtSzZoPYDVS3QK8M9J/0JNptSHyB1SwfUZuK5Un
         DiUdwDFWaphTV8F2CzQBjEDAtGelqfX+xAi6JkMtHRPYns5oGPPjAolSkB/pdVNWKods
         DkiJeJLr32gSvuJmCl3kFpdDdyYs3vcQwE7woa+2NXfUpUG1SYaMzuk1Hh0Ui3gw9fKS
         +bvsFNlk1RTMED0chhqsgKMOoVP4t0yzyh9R+HqDN7tA3pJo+1e2LmraUkgKNKdRIaP+
         aJjol4Nmh3aVWkd/c78CiGWl/cFZHBSb9mBzb1v7/A4L89EKZI3UJHWw+3vyIo3h6yvB
         G8cA==
X-Forwarded-Encrypted: i=1; AL+hErF8M41qllhiSd6Lk1PBZKobTIc1/H77sfx+z/+CFPc+XBcra3ZsnZVjytRFXosAltXcNphunmPhGFC9Cg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFU//Y9bk1f2OONQOUvcpJGi4sUsmPW0mjgpwlD3nvekioPI3zq
	Uek0kuEsfLqT1knGf3ajK5Dql4lg4FWwpnvsMhhGWhz4Fn06Ot2tq02CGpZpB80FHLIy6X5gbJv
	JwCdlShQ=
X-Gm-Gg: AZFdTZd370QfU/0dAjoGd//+1dFj56BigsMszw6dEx/8Jm35WWwjkjTKctHaKc6KMk8
	gspmBKf8ipBdV40130MUN3qaccfbBKmJmJD6nnjZnlWsxZlRWcmQMj7p89F3r8XoWk9XxT07Ca4
	JOCD2jSn/hcGU2sqj/6bTF1BHcXfail4DFdNhpKZkJyGnEWVC/LJqszaSxmMXW1LcMr/OOKXd44
	Cu2AZ0Wfyo5HnC1qdHzuKxgU7ynTbX6SAr7DJRz2I9Ta+ZUVcDACBBZ00Qfqmi/zwWaURIA0fO4
	rDrMK7Uv9HeUBLncdQZI2LZ1+HFRV5RHf1bEjIBs6AgkibNk6W045jWuuMNfyGJoE3TNM2Mmhgr
	brFI4v40BXeTm5ywapvEFKNVADdx4YqneY3fLL60Mpjy3rcQPBsMgIbjwtlG+fmU8FvS2R7mTPj
	3xyj8VAK+cuW0p6sWqHuhISGYDcJQB1BjnuoHkpgFoVhaBh1mBfrSO1bwsCorf7RoEh139BsARe
	S7oNhaK0adK5x4o0u56Xaq2uMXW7Dyi2shtJqWx6jiNJBQdHaaDKJSH0evhk84gsT/xraHrbXOQ
	/hPjgcHb5AT/fcTAKP+xSmNsdgGLT3CuxvT+HQmBO68cse2xJ29YSUPOWnQf0MWlCVy8pMGe6J4
	PPe7ZD9kbOhc75zf5mgBth0LpfQ+C5Tx9SfVP5hWaTVsSPtGg
X-Received: by 2002:a05:693c:2d98:b0:387:4726:abb3 with SMTP id 5a478bee46e88-38a40ba9a79mr3138340eec.29.1797342460189;
        Tue, 15 Dec 2026 05:47:40 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a30316sm4944160eec.16.2026.12.15.05.47.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:47:39 -0800 (PST)
Message-ID: <e3a9c981-9c5b-4951-841c-8359f118963b@kernel.dk>
Date: Tue, 15 Dec 2026 06:47:38 -0700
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
Subject: Re: [PATCH 2/2] block: allow injecting flush errors
To: Christoph Hellwig <hch@lst.de>
Cc: Johannes Thumshirn <johannes.thumshirn@wdc.com>,
 linux-block@vger.kernel.org
References: <20261215124046.686326-1-hch@lst.de>
 <20261215124046.686326-3-hch@lst.de>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261215124046.686326-3-hch@lst.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

> diff --git a/block/error-injection.c b/block/error-injection.c
> index aa8ca7808b5d..7b7baa4f0977 100644
> --- a/block/error-injection.c
> +++ b/block/error-injection.c
> @@ -41,6 +41,7 @@ struct blk_error_inject {
>  struct blk_error_inject_delay {
>  	struct delayed_work		dwork;
>  	struct bio			*bio;
> +	enum req_op			op;
>  	blk_status_t			status;
>  };
>  
> @@ -63,6 +65,7 @@ static void blk_error_inject_delay_work(struct work_struct *work)
>  			struct blk_error_inject_delay, dwork);
>  	struct bio *bio = d->bio;
>  	blk_status_t status = d->status;
> +	enum req_op op = d->op;
>  
>  	kfree(d);
>  

Who sets d->op, I can't seem to spot it.

-- 
Jens Axboe
