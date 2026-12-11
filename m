Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023787;
	b=QZNgnAk9//AA+9Zx62m/ek2LUoVUzoNok92oE2PYhHjzo1imoaYR4woDby/vUuE9YfTt
	 gybwmdzZfsQuRMsW5L0QvKotB0BBuX7Kf+9lvlBct8WLx5SzeLwnA67cu7grK4bNwmK5V
	 DHV9+N19lpkkI9nEQhNX+dNGSBb3UccqlYARbFaBWuKpdOOOAIwEyAm6d4Dnlua2Q/FYk
	 P6EI7MtdClc7rXSDWUrz6Gxr4cJ8pP96D7s6IutI2OLchHdvgenQ3SmGIcUxFk7eIsSx4
	 vmSKOeazPYUKQx73s/0E5eHuQOCOgnPIhspoeYANXNwmMaTmqosYJyi3ASLGzJpHfbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=WDkIjErTEqZJPSwEMMmEaeJSP+7nx4tSg8KvlcfhbFs=;
	b=uvTqra0LWtplwu2cpVv0EU3un8etkYHXCLJAuRCnYNEAbq74Co7XWeTXhxy+SOwVPlwu
	 qiQKXpeyAznQyw96IFFj4OoZmAfpe8CsWpxhwOBCblPmH6ChZ9hEFnOdOTAWhUGBh9RY9
	 aKpDykKBp1QX8+BEhrP8xoxYA8rcfXXLN/1UngfzR+vjJ7XpFofiqEHCKuRYe2Vh8eAxD
	 tUPbyIEKvJG43/ivngpLjJMqAkJUJwz1XV2e6jQ8BvpwNQK2t+jTt3Mp9RGtDkG9Cvbu5
	 zvZ9qkrcFPaIkQXsfUqaak4W8mTiapdrilP2EFJ8VWTqT9HGu5oPI6Kmm44Lxy4E3Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Wzjageqo;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3B14606A31A
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 21:16:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3B14606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Wzjageqo
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so1995290c88.1
        for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 13:16:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797023786; x=1797628586; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WDkIjErTEqZJPSwEMMmEaeJSP+7nx4tSg8KvlcfhbFs=;
        b=WzjageqoV4yfArc3EBzOp4sgQ0rhKn12N+VB/RuoRyke4IF2AqB0Y47Qyuq75K7iqa
         8v/7OMhXRQ3/RMjzYa2jKsDV0trUSbv0QH1t/QSTg/rd8S8OLscnHfiZREsEXhVhMXiC
         Zbj+u1TrpvfNqgjr7unQekT13Sm10XJYgIviLeoq8NwTrkZnUqBjgw676319M89K7Smr
         HfcjFF56K2xwQJZq+lFZYT3GLF1WaUPb8uDEdHZTlyOSSInz0i3C3nRDVYLuY2JArROt
         ZEzwfNiVihgx2tOlgTlPuMbPWB70fDUUuW3zlHGivtizLUy8pc0l/qDC/Dhq4Q06xI8z
         whpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797023786; x=1797628586;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WDkIjErTEqZJPSwEMMmEaeJSP+7nx4tSg8KvlcfhbFs=;
        b=U+ftj2nWHLbPwAkTM3elIA3vQ0G6qZb5nG77m7YXwq/8sZOp6H1lzPIybD53jweoos
         arPnVZGHb4KBWGEn8VQFeZxoAOTMt7sGQpWYeFhsJc5DiIPtCLVvdCQ7a5F6cB8vwPN5
         cEFaDyr9OJdhsyTxF7q8AWhc8QD4MED+5FXgIqARCnsYWUgqSILwxIvRJWM9Pwsfc1n2
         HcOpHcGP6N9QUDtW3aV8Bvt8O/lbCRnLHy1i13YN1czp+s42h45qucPUnSluFWIaB4jM
         hheDQNxwFFh9KAErAOFYftCQZ48nzndsPupZq6z7FuNsm/K+U4xvda6PATwQ8XQ3soHq
         MYtw==
X-Gm-Message-State: APuU4Z9tM9CfIZ4ozFG8ZVrnEXs3jdmzFW6R9gHg2P/mgps8a7FO2C+L
	Fa5JIL/Enimx0Qg3l2k8SwZNpK/jIP6sLYJMGne56KVtv1Mhiqwm37d+QNqmDNHPSVw=
X-Gm-Gg: AZFdTZdIz3uAMtb8UUSk+ZFGlWw5VI/vO77QQw1ccuhZHjzvE84w+UaY4hY2VHF/xN7
	CCYte4oml2AbPDP2IwbIrvXO3ct+opZz19c8YbCPUyOJ8ozyUlQrrkA+Ns4EepFu4Jb/g99M6fG
	jh0j/MLiyLBgJ4so41JPkQShOzw3vMRn4o5CqnnWl3744ZB+AJQR3JMojEhDjmfSfO11YkdpaGp
	DY26sbaRVPfuT3RihyKPd9ottFT8h//5MkT84G6v5mdvUSKUX03+ibW9vm5rkQvMjGWCEEes35a
	p7RabarcarM/iN1s9Bn7GVxjJOR65jyyhPY1h4w/zFlj26sk40lnswBYXWuPiUh5RXgCVYT+Cxe
	SBm/PlQTBwZWK1kpk6StmwemDdbRXOD5wezv9xCzqJJpw7303DjTYif2ITrH/LCaF6iKvBVzeze
	tqKtcdg2D6yyTAr3BzbFXqFTC3M22nrlwjlhTzjWJmDFNVuFT8n3ggMeXJSLH7ul4Qts9iwVUT1
	45XtVZQMBpKGZa9dwUujz/EPF6F9rWPE+zmSj+iTh1dgZzJg4yiq+2HSMRm9zVT134R44EWaiE2
	rRvrwNH+CT+rZoisEy9A/kqQET3O6YUZCAB1kRP0GV69cy0AU49g/IRQRIWjhCdjgOxXCYYWxjV
	O7031oVQP2dec9eMz3cHyqU3SyNPdWzt2Izr1GI5cx0gw94a5
X-Received: by 2002:a05:7023:c9dc:10b0:1b6:195b:e76d with SMTP id a92af1059eb24-1b6195bf0dcmr1755892c88.22.1797023785884;
        Fri, 11 Dec 2026 13:16:25 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b6204e5279sm874808c88.10.2026.12.11.13.16.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:16:22 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Ville Baillie <ville@vmb-tech.com>
Cc: linux-block@vger.kernel.org, bvanassche@acm.org, hch@infradead.org, 
 Christian Brauner <brauner@kernel.org>
In-Reply-To: <20261209092903.806836-1-ville@vmb-tech.com>
References: <20261209092903.806836-1-ville@vmb-tech.com>
Subject: Re: [PATCH v4] loop: retry short writes
Message-Id: <179702378023.371922.12242036433883754245.b4-ty@b4>
Date: Fri, 11 Dec 2026 14:16:20 -0700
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


On Wed, 09 Dec 2026 09:29:07 +0000, Ville Baillie wrote:
> When writing to its backing file, the loop driver does not correctly
> handle short writes. If the backing file writes fewer bytes than
> requested, loop can incorrectly complete the entire block request
> successfully, resulting in silent data loss.
> 
> Commit bc07c10a3603 ("block: loop: support DIO & AIO") introduced an
> asynchronous completion path that did not handle short reads/writes
> correctly.
> 
> [...]

Applied, thanks!

[1/1] loop: retry short writes
      commit: 59c18a860a4235e63f116fbf433b75121cf26737

Best regards,
-- 
Jens Axboe



