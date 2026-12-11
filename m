Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011575;
	b=WrJaFz8ETusORO0ZEXBCnACwkTbpK/LAui+IOVbZUwaQ50+smPaIQCPjd0qUf7yrI6JN
	 Q8QerN+qts/GewYaYc+q9QhPQQNMi29Z51WeKn5vWaaobBHy9Prk+//BeIRbaeUHUw91A
	 mtu32L3zdjbMXfcK1bVv58oVlV81OLgTYymWXTComusZuzefaxu14AhVyc3PH/a4nQXpH
	 F9qQwKBrThEVKZIBKzIrLBPsZsOXdObRDbBm25X9WqMJVK5Fxh9p02DEhHmIN3MR1y6JZ
	 2HhNO/hbziqBErO+m+wmjhsGZV07fFBjIxKdOSMU6X0DD5Lqnw5AKX/5HjV1GtSv/9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=BQDrGH13IfVyz6T0vaOx9NO2k+byth4hvjen5eDnJ5o=;
	b=NdHa3nSG2s5IdZtz/QDeXVzLSl6u+RYj4C2qzGbp0a8n9KtSH9hjTsn08NpCgGBwqb/0
	 j+spxIuz9pcCwOjZmAP0GBwYczMq3EUIpCFkAatY4A9r030uC7gofJa4sEdDxsfw3SlCH
	 UL+3YD2yyQeV+lEbkOCO2BYZWN4sPOqAItx7lKjwrg4loVZBycH1MMxWegCzE1V85EK+s
	 NhS6cwFiuNIFPqLdc/vPbLOBS3UDH6t730bHfMGmP+w6OsLBCdMKqJMbb34AnqwlXUuP9
	 kyils1I/2vYrxddducY8Cr7ItLgUMj3nEx0DB+2WvgRi1bL4GM4aK/LWh1NpvDBXTyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=RFuFizfc;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B889C60A2630
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 17:52:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B889C60A2630
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=RFuFizfc
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so5973135e9.1
        for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 09:52:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1797011573; x=1797616373; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BQDrGH13IfVyz6T0vaOx9NO2k+byth4hvjen5eDnJ5o=;
        b=RFuFizfc6C8uS74IcnZYxNA6wATwES+pUPVBXchp1D7Xt/vJ5ylX06JoE5vyNI5Tz0
         4AphNkNoapQ5NOqh9ldL7B5svBWMk+PX4du6lhQiC1M3F8jaUU1bfWxfonuGFH2Ongla
         phkeYfaYn5dT5rpHDNkrw2G4M0P2P0k0fL47xUp88nDwmDEBHtMKBTPDU4izQjdk6GMg
         Ea9L1xBKhcX0Q6Ku4WG2K4JFcxH5o6sC9L7h9hkgOmJuhEplSbOWazxfiroxUu/vS+Wd
         HQptmBqyQkQ6x1oWxabIGZNBL1yNsp/fOsSS3WPHqoiSFsqYKkh9aEB25LWG8gXoai1o
         hJ9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011573; x=1797616373;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BQDrGH13IfVyz6T0vaOx9NO2k+byth4hvjen5eDnJ5o=;
        b=qEzl4JOvWfiBMZFmsewbWIDcWBrro8LrcdH33XwbEBfed5CmC8Keq/TrNbg1FnZu4c
         KAvyZ6TPsNO+EPaOh4fWNnr0JQKfnIxwjejWIyn8RGckO8q/n7pOMFAR/LnhWxB2F5kh
         97zvw4o/DvxOkL4u7sDg4mMOMWL3D3GSezJkBbLF5YffoEKth4C6yWBdVJUA/oqi8B4p
         K9vq1HyEpAzXHAO2WLsiNE09nZ09rWZ8m6r22w42REkrZPZJcwhKmTfcU8WcVzdVVs3O
         pPS5k0ZEVXGok+WEGnTbx87v9gG2RvF9qVEQc5lccFtV8k8tO0yUrJAT/0p7NHci2iDd
         yRkw==
X-Forwarded-Encrypted: i=1; AL+hErH7hCzH17nribLuoPA3QY94TIyH5qFjvErv5mhcpmQrTwnj35/oAoCFevXp9shVrbTPN67FFxk+lSjedQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/50fXaX4Vpod4jrZC3+Eyoo317AarHGvDOVGIorvEjPtKWtdEy
	4rfOa/6xQzZpPj6hkxdhYQwZ/FMoSptVFFlzc4zKuGhqNiu7VqnIg7WmKrhz9p14fJs6tpr0knH
	fKi4oLUQ62w==
X-Gm-Gg: AZFdTZcvw3WxVMQj64Yt3n2ggy1+HGIi0NdIAKdcwvBA7JoZZeSZtRnCxvfLyt+NNQi
	6CWozrnMztwBCXo0hCBHr6LT2SwDE2m5pqYV+5ynydBqmkp9OhkUHAwFmFro55nCPzp0BzfMp1b
	yw+qVjsqrJGukji5V57MNa48CKK7RAMh1X3ZISOc96No5ShepPghiqo7kubmLFyImPU40KdZhjC
	R6kU5YE+2IauzSCFC1owULq3kAFGG1pNNZxIxhX/j4sPa8pbmHE384mfgQYaXO04fW5Hyb7oppl
	ohDywmRWojwqwmTAGm9G6+b/ozGEgxOxa5s4nxEGgkq0TEx7HMo98Lv4hqbEbaod/BagoJqkmvP
	f+oX0I+6v10cbtoFAXf4V2mM0VOuYH9geSLf5J1uFlk06K07AZw8GL1f3vmtA97TXyhxc62dRDt
	p2GSkrc/z6pkBN66VXOvkPjrth4jJYcA7MhGqBhOtdieEdwdGbcruXa6YigFre69Yej43g6TLEZ
	RaobaCjut6y84/0mwFaG+yo47D99NMKnxlWlnxtfMhtIWRuuqZ2nqQzdyxmkvrWd0QTKRpK/KQR
	Yyy8adtiafllaXNWOox9ztOKdltPwNKQhnimkdU0PJ3htRwRjWNRxurX7mBtZHMMvqLuOW+ux8S
	rAXnT+/yPWrSA0Kn95L4=
X-Received: by 2002:a05:600c:674f:b0:4bc:1d21:f1cc with SMTP id 5b1f17b1804b1-4bc27a11910mr77198145e9.19.1797011573254;
        Fri, 11 Dec 2026 09:52:53 -0800 (PST)
Received: from linbit.com (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a781f4asm64871345e9.6.2026.12.11.09.52.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:52:52 -0800 (PST)
From: =?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Subject: [PATCH v6 21/21] drbd: remove BROKEN for DRBD
Date: Fri, 11 Dec 2026 18:51:46 +0100
Message-ID: <20261211175147.688458-22-christoph.boehmwalder@linbit.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261211175147.688458-1-christoph.boehmwalder@linbit.com>
References: <20261211175147.688458-1-christoph.boehmwalder@linbit.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove the BROKEN dependency now that the DRBD 9 rework is complete
and the driver compiles cleanly again.

Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
Link: https://patch.msgid.link/20261206233942.344522-22-christoph.boehmwalder@linbit.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/block/drbd/Kconfig | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/block/drbd/Kconfig b/drivers/block/drbd/Kconfig
index 713ac6c9f9f1..058a30efd6d0 100644
--- a/drivers/block/drbd/Kconfig
+++ b/drivers/block/drbd/Kconfig
@@ -8,7 +8,6 @@ comment "DRBD disabled because PROC_FS or INET not selected"
 
 config BLK_DEV_DRBD
 	tristate "DRBD Distributed Replicated Block Device support"
-	depends on BROKEN
 	depends on PROC_FS && INET
 	select LRU_CACHE
 	select CRC32
-- 
2.56.0

