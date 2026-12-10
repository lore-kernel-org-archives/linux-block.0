Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916610;
	b=RYPgxV3ge5QmCN9/1DDNE4ByMBZ7C/y31t5vIxyg3J2HCO+zGta2RDQsPmalGeo0cqqC
	 E6QWgCZLgUBnICxuI/kHcb0fPNZ8tj8JEu6kLmvQh40xUKW5sCki4SVNkRZJOD3Clcfop
	 SXiUxmJZg+DqcKxoEN/aGf0pdtrAaL6RYCUKiTgYrqNM1bAhTqthKQfJua3BnBBaLwz38
	 AW3Hz9wRzbzsxVsTHxgeEPPZwIGYUmOgdc5aIoQn3iWu/DCTtwl+/OGFzQlVTJA9615aQ
	 NO12x25a6G4kwzZHIw4sjfoBi4A2XWVeL8YjUhhBhHK3LeWWk6paN/x+OqbBvuOK84A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=/ziCke0TqXAO9+yjdSDtPDEfR9p0+1m6jSZATtlKefM=;
	b=szLnk2FNOYB5OrAtb3zmmAT+iMeC8k/h6dp554dNVFemJenEJcFdk/OeK4CMT3BTDHEg
	 AyZ4v0PEAN8+TPj5jqs1/px2U2/GWW4rg+XU0P0DJOnnjaMWGgyEMJ9sAushjdKYkQ3SS
	 0iUE6XXDX/sFKhb0SGb641iToGjMDcXgNDjKEZviEpVXGRmgwSNnRVIiYKW7FXA+1houJ
	 ZGuqmxZ8Fg/ElBXePsAbuezIRtL6Yh6vx5SgrgtzV+jCt29Y4qnx/OAJfPQ4ACvoKDTAn
	 X7l+Wr64ZpdSAiOtgA/tblWypnRbHd5GnGVmPvylWL97ykP93+JFNXDDnT6DiAk6KOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=hOPUm33+;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4208A606A33A
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 15:30:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4208A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=hOPUm33+
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5adf7eacdso1599402c88.1
        for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 07:30:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796916609; x=1797521409; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/ziCke0TqXAO9+yjdSDtPDEfR9p0+1m6jSZATtlKefM=;
        b=hOPUm33+umiDSj8HRsF2siTUNt2aPCwhkdDh08NoQtFacNOkXzyA5c57dVsmabLM21
         O8BrZuGCG/CqdKiQq4sM0N7advWWhzyftM+/rj8WdKp44+3ed4pyx0XMz/3L8Rzyhjcy
         ew+9fKqnCg+R0yLcAIFduAJScBm302gviq/KrKwp35IIK+ixgF5Mzyk7abQL4BvszRgD
         BLS9V5dZ6wO6ZhGV42Rh/ArKcZxG2X9H4MlislFyEzy/10gAXKqSidyg4z1Ac8tnGufg
         P2DTvlNm0ltB8IRClXiMJFxO+Du6ZDgrpNTEpUVxeKIpXmCvip/dNdhyIXVe8QAHABfe
         Kufg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916609; x=1797521409;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/ziCke0TqXAO9+yjdSDtPDEfR9p0+1m6jSZATtlKefM=;
        b=tVKBFYHQAz8BNJ4Q1QQLQAm1y1wxcqYVNPTShq2CfFzaCL0sdEV5ccxkqZ1EsEMDZX
         jT4WUkBxxmdak77nGZzrvnT9F8LHYhD2LugKr3NO7pcvUlyXMG1WClR2/xSCACpk6HPl
         idtK1Odiys13Wvayyu0uCuVWKS9LKmCL8iPPWWQw/bb0+UMB/E/BIzgU620UhteBOFSL
         UHafy6OAjG9muA4KvnGBnqec2VOB8S6jhQofgZENtw4pIT9HRAkJ+2g7vBvvrbK0rIHA
         VnaZq+VNK+34yXNpxK46rgsOyVpMrRFxvttuWqZSGfuYpQ9ecVzR3D+Ky4jQOStecWDj
         9wgg==
X-Gm-Message-State: APuU4Z/HXavusfb2IrwThhuPf5HLsgXfJlQY1gY+vCUYVj0aTYjyccqu
	Jd4QatnbRUAY+4Yqqma9fU84+nkdtIsKNfeNNJKHJQWWf/ZauSseT7JVcIrJNiPiADhpVDWA4FC
	aDDUMydY=
X-Gm-Gg: AZFdTZd1gPT1P+H9iSaJ180N4U8FsSlq0MVNHZn3tTO0uhZ54/2hHAXIXLUG+uM3aKv
	NrH0+TS+Ata+kYXNvmirk0KBIdK6WzyLiE2vwctCYX+2Yi4vO9rsh/SCBjGVTqUnVsJbWAx7qeh
	Q60US1VADQ+kO0TYKk/N0cYl542BIeqeEDgpLd1pQJp9MvoobW/XyvoN6zaompMKxiRx+gj7+cY
	QJTYoWPkYt4PqQWsaDW8OD/DsHVewqUAbDi9q76U+N1qiqO/+yYuFqlfgvdfrNHmS52vwMcUVIh
	H7tCZQdZhNJYc/lTa5RTQDUXjNU9bfNzd8OMCjvtmHHRtYA+LV31tNw3v+ZbwKMuzmeMZ8CFg70
	1BgJ3jVk7UFxyDqn+UpQL3fKHS76kVzHgy0jmMlM3qsdU1cEv0l8QJJM1c6NTA0RUU29nUakXrH
	d4KtvndtZbROhChWOC0XBp+ZWOnnCN6wT/KmF4JssiVhmUBKReFACJYoIzkK4gTEdfoB6q0dXNj
	ah7VbgUKM5nl5Oj5d6mB89jkmIhSBXYuieVK9L7iW+OtaR5LUlG5FEFT9zj9f8Hqjy3LRdiOk2B
	K6FEqCfuGrCsv4S/eCGdNHVCM6Xvy3o5+S7gxnpVZDiNwmT45OJAl+9542ICONi6a2fU16vx8Ip
	gtm3FXkfq17EG7+rLITm32RXrZb6RhoVRBq+9Uxj2+9v86+kl
X-Received: by 2002:a05:7023:883:b0:1b5:9b36:eb04 with SMTP id a92af1059eb24-1b5fe898e97mr6805635c88.41.1796916608475;
        Thu, 10 Dec 2026 07:30:08 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6581e9sm17470081c88.4.2026.12.10.07.30.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:30:07 -0800 (PST)
Message-ID: <00d66b2f-078d-462a-8e6e-40a8741bb895@kernel.dk>
Date: Thu, 10 Dec 2026 08:30:07 -0700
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
Subject: Re: [GIT PULL] Floppy updates for 7.5
To: efremov@linux.com
Cc: linux-block@vger.kernel.org
References: <304fa102-1818-4cce-a10e-87a9c385d943@linux.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <304fa102-1818-4cce-a10e-87a9c385d943@linux.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 7:58 AM, Denis Efremov (Oracle) wrote:
> Hi Jens,
> 
> Floppy updates for the 7.5 merge window, based on your for-7.5/block branch.

Pulled, thanks.

-- 
Jens Axboe

