Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023792;
	b=qRe85j2yVhz26Cg3t3lx082oZoPQmKSAwId6f0J2UKoxIArN3+GJZOYFjVU2WQXrt8BX
	 y0LL7csSkSM/P6NAe7JyEzupL590wQDwtkcye75wxP6lzYp4fKjBDxtUKmNjQ9WUYId0v
	 t6ToOLDQR6kkLINk7fOp1xGcHyME1N2BPrknwPjFKqTVoMPVpodfTnb6KlRrojM84+R9y
	 Va+6E1AYf29qv7o8LlEQoKO+gKB7q0cg8z8AxQiLANDwd9StqzBkermKzYipc+RjuvfRO
	 cc8TnN/DVpT/oUuxlC3uNKiUzl2QLL0TkdUn0KJmj4ZjsNdvzwNY1nUqPJ7+oCd+GTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=y8j2xAqtPj7f5VJAvlQMF46rs8RgwTBnle+pTTPyYT4=;
	b=IBdT8riqc0HhGZQRsseq+MAmiEQD04OxGaduCElSwPM6xEPyE32oh7tvEUIciwfLkyyl
	 MJZEXVZ6NiWIll6ntnVuiuEpbSmKgSi4kEbliUywv+h6l8QKOiDcTQqxbVefGHF6bMcLl
	 B1qZPMVFr6uZ3/M1vtOq9BFnWY1kI25gbyb50ZOYMMJCYL2o43jF+x5fGAzqP42/5yqiC
	 heQ3y2pldaE+0uzvhJNg8s9AmKS5FyRlyRfNTUSJN9DFgl94Ut7ucYQmBQ0NRgO1H/QRr
	 ++9VHpIAj6izobDCx52zuk+TJKWkbkUVZnqcUO0JUjMbFe4NOCu9jpPlwJYDdRjAQlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=vueVs2ss;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 966B2606A31D
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 21:16:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 966B2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=vueVs2ss
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so2808339c88.1
        for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 13:16:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797023792; x=1797628592; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y8j2xAqtPj7f5VJAvlQMF46rs8RgwTBnle+pTTPyYT4=;
        b=vueVs2ssiX+c274UscFsGRZJkmitqIg7x32NdH8jkpMib+3pLy/isvGA55/RlXzhcC
         KnOn2kxGooMg/mKtg4JF/VN/egqY57461Ri65jXs/4qLyKsNMFV+xWb8/dhp8nFDU4LZ
         v557K4bs2mdiXEewmhhqA4GamQte0dqq5OO/4CkTjR3RJ7Lhey1Uy7NBbiJC5IzpMdiF
         xKEUGRACS2CaBnjW3pV6+OKBbj4VzrbOx4DBq8FMmJUsvbGuuBZdajsKnNdYBqV4ACZF
         RY3oqUOevqYZ8clOg2XCT1ZS96Insiozqk+f5uNqWSyDoQ26moXk1n5HDE+xl7OMyNRn
         e4KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797023792; x=1797628592;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y8j2xAqtPj7f5VJAvlQMF46rs8RgwTBnle+pTTPyYT4=;
        b=Y0drk7Wj9eahu2+u0aurZFx9zPaL7eYFY49olTjA3cGgYTj6QekHZlHviNzzaCevg/
         Rlsgi3LTa4c659EN9aPN5CGWnM+imDspla58RtLCJXmfk1SHtUvNo7BzlZCAyI7nlhqK
         te2NcQh59Z7t3lU0cqcbbGn6JhLhtqr0/wXQe3YBJ+yzZt01FoHby8TY/2GbI6BPNeUf
         RlQUYl5d1kTTGZUMaf+K+tE62AjXB/UWE+ROOWzHA/yYnUuBCN6RNYTQJ9gDL5rcyNBY
         V6rchnSnKoCx8Jjz4nBFJF94KeGcTxIKxhAqWCdBkCQJEuMe1GY+e7QG5xhN2S2u0d25
         N6sw==
X-Forwarded-Encrypted: i=1; AL+hErHaDBaYB1bHS4QMCb7oxaYr3UwlF8yUaxQsECWEcxlg8nc0MmbgwV9UnNhmu1JvpX6pK4AJqZQMQclRnQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+FBymj0y8q0giO2oBv8VnwdIncmJ4BPy32QhEF0VgIqFxNkLz+
	eLODfcOgGs8zTxA5EbXxuoHNBY9cr2TqtGKzRI3lHK95XX7EtDpeVIYxKIlNbOBuTzpZ16YyO5Y
	/p4Wsa4Y=
X-Gm-Gg: AZFdTZcI1qc/nQ2OBUj/1WRWCsDTuEyNvnPX2QDndckVrcP5DlpW5Pc1jq+OcX5/MKt
	GWVIk9pbO0kX1/CRiswMAfycNxJE6l5PfYfVb8iLp7uG9IsqWuBqiCdRSEF/HaBQcVb1csrJ4u5
	O2vV9/+Q5w+yMez6QeKgYdOih0SXE02RXF5NRoCW7/E5GfiFPsT7uR0VNHWHEjl6bWWe8s6ZcRX
	TefuFhRfv6p2HDyK4S2ok2FnREzEHuwuNm7oT0PpbPkl7s+X829Ftc8BDp632fXzHyF2G4Ocwfi
	ixCSks+1AuN+kqOJ6RTewM3IprRow1O2Shw9thrT/wWI2YD0zPGLOydNMxPcA5wpZmZRZdbmezi
	82tfGwhjISuo5wGJRxKu7QVn04vyg6dfythNYwOy95Pc/NBjsa3LXHpkQHo+cbB5mY/znucJrCk
	+Rm5QPS6q1zazZJiPzt2ih/ksltOvaY8llPMirfmb68sVE3oAAAkpwuvssZDllxP2AlFYMOHB76
	w7+6W1a5ZYC6C9ROT5cZVRJBdsLNujR1bp3uWG7q9vnzjRRckKIP4WHbNdoOBVjhhQn6HuxfsZp
	52C8s4Bjs9mn/FgNWAEOM7uE4H2kprb0jDH9WJMElLMsW+qz7XZvqFm3vjwEvFnvT+5SNsrByD+
	CkUyTqWx/vFGC1ATxZDvZDQniQQwuU7mbipUHCvE28AYYOu6g
X-Received: by 2002:a05:7022:1716:b0:1b5:e38d:302b with SMTP id a92af1059eb24-1b614de7e0amr2650954c88.27.1797023791913;
        Fri, 11 Dec 2026 13:16:31 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b6204e5279sm874808c88.10.2026.12.11.13.16.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:16:29 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Wang Yibo <wangyibo@kylinos.cn>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Bart Van Assche <bvanassche@acm.org>, Ming Lei <ming.lei@redhat.com>, 
 David Gow <david@davidgow.net>, Keith Teeple <keithrteeple@gmail.com>, 
 thanhnguyentuan2007 <thanhnguyentuan2007@gmail.com>, 
 linux-block@vger.kernel.org, linux-scsi@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261210090501.241825-1-wangyibo@kylinos.cn>
References: <20261210090501.241825-1-wangyibo@kylinos.cn>
Subject: Re: (subset) [PATCH v4] lib/sbitmap: test that free() clears
 alloc_hint and ws
Message-Id: <179702378898.371922.8051517939740029856.b4-ty@b4>
Date: Fri, 11 Dec 2026 14:16:28 -0700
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


On Thu, 10 Dec 2026 17:05:01 +0800, Wang Yibo wrote:
> sbitmap_free() and sbitmap_queue_free() clear the pointers they free,
> making repeated teardown safe.  Andrew Morton asked for the sbitmap
> KUnit suite to be updated to cover this.
> 
> Extend the suite to check that sbitmap_free() clears alloc_hint and that
> sbitmap_queue_free() clears ws, including a second free of each object.
> Also check the embedded sbitmap that sbitmap_free() is called on from
> sbitmap_queue_free(), and add a zero-depth case that poisons the struct
> before initialization to verify map and alloc_hint are cleared.
> 
> [...]

Applied, thanks!

[1/1] lib/sbitmap: test that free() clears alloc_hint and ws
      commit: c46f7ecbbd38d8d4b908b9764c8957619ba2efc6

Best regards,
-- 
Jens Axboe



