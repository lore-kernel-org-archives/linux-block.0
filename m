Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655774;
	b=renQjJPJv8Dj/deDyFcgQubfNVn2Ft+R9plP00bEJFxdnHC5eVU/GQwKoiYG4R1aQQCG
	 91OdP3KNP7eYBhpj9maP4Qn5uviZbLNGL5A3z/47SywOF+g7q2T83KQKyrzL4Lz0ImLkx
	 Zxa2RYfoAv1RTh3mNflwygwCFeJtvpZwfH2+3AzKkyWdy4Y1lthKqRhN+Lz15gEetR4zG
	 qTfe/cYqw2Lg0VO+N20Smo5R4FCQm04K/RG8SkwaxUctxxMjTchdTwYQM2L2GI2cuUkqw
	 ZOMnxqSvayjc38vZaB82spJOo8zrW+jjpIbowzDMCWtvQssvbn/CN9gy66l/uaJoHzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=DD+4j7/0TS6t2ETdpKfOayHhmQWYXwlWLA6YZxCTx/M=;
	b=1TIsJGJwgjsti6mmLPa6wWbr7/w2yNTA/i5LaM0Rf317omg+15i74SubL2T+D/FU7gyo
	 B/e8L4zdw72w2qes3pl1n8fjiVmGQvxNM8WJkcHEsuTAptVZNo/ATnEG5b7j/chpmJka3
	 6OpFAV+/MJtxRS6ItXv9eresRxujIjXJJ2jHxxvqsQEiRJMUbFge+AzX2aCAaxEG04iIT
	 81uh7i4MdFOm0UnIISWpAF5rsYYQ+v5hk9el3Eu9itkh9oxxcPPhrlbAN/V4bGs3RCQW0
	 IAhi1yCTMXbScOodhu+KvgccRnfl1gCeG1Iwd0Qdp8uxNo0j6Fmq0oiSpl1EAVR39Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=la5MiPhI;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAD97606A687
	for <linux-block@vger.kernel.org>; Wed, 30 Dec 2026 18:36:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAD97606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=la5MiPhI
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38abd922fc3so11663759eec.0
        for <linux-block@vger.kernel.org>; Wed, 30 Dec 2026 10:36:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798655773; x=1799260573; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DD+4j7/0TS6t2ETdpKfOayHhmQWYXwlWLA6YZxCTx/M=;
        b=la5MiPhIu99DEXRIAs7mweg7Lbj4tgdh/9mlssSxHQPU6jky6JXz6gXEhXDeed7uRT
         6MRJmbjQKTKvb+QCVf0mC+PUba/Oy4jahRLbpscJZDNTLj1Mu51iEmNzFFLy4JswmUCS
         qBW5c5KaPTMl1djLm/ag8CXfOmDT7R+1M2lvpyvVHJ4A4c11ryUH3dC2rA8DDJUkgQiX
         apo14XhcFI9HKuYsS0GFskyp9GbJaiUg8TyMIVNmFQtubIOm6FIzUfBqOxDT25jETY33
         XDs8D9qZ2oOADMtc1Vu6JlA7BRfnL7eQf78bTYJ8PF+YdVNzndM4pf8kkuQsS7MOf2x+
         MREA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798655773; x=1799260573;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:to:from:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DD+4j7/0TS6t2ETdpKfOayHhmQWYXwlWLA6YZxCTx/M=;
        b=kErzP7Lns5SN8teNUeTEv5KpQ32iK79iWg2rUMu1tI9cNoUZa2xGP53jbesEJIB4aG
         jZbpMzQ0z4a5MEy0Qa/mclq6lb9XvrC1j67Yut8DGGeX8lSJvqvn+8kadGP3iHRKSFYf
         BXHfgvX1s7BX70H0hDxWosybo/Mzs0QRTAY1RQRWpi6UwSOjTejyceLSqhJE6YSa8Mxw
         7vFVsN11Yck6jHfhyWMZ4HmSXgnlti6gXVR7oE5t9Eny+vThi6XkEfa0Dt+HDYAwFn6j
         vJJziu4tG0GZ/5CejEe6uV8ptELi69VHWxOcX2PeZdpoooYJNR3+GzWidoxg1vP4HOTs
         BMuw==
X-Forwarded-Encrypted: i=1; AL+hErGI8jV/TGlJRJ/zUagHsF0t4cJFHW2AQ2slZHwqAhOCXLGziYGT7v5Ox01YBlQ0DhQCBefMcgJ+uT+nUQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGGU208EuYPRv2JZ0kpThwFmZnj32ucpnVNX2McX56oujFnwG1p
	0lLkZQsaY1ufJga5nXkCxACuRV3M9k5skugeyODB1IAez2qZXkCyH83XNTjZU9hdyTcr0gWd21R
	xaf0KJ1o=
X-Gm-Gg: AZFdTZeixZn3ofqbU9XU5baMVcy8jUs1dNoNRk7uO/ku2n8h2xlp7OKxkkIQkU3tqt9
	krhI0ZMDwRxn8/pR9ophvRGBwA6P0ZVEsmDwuENIRqK1+Smhi8jQp6sJyrfTK1jvGLRJsBAkzVr
	Ui8O/mrrS07kW219CKpCh/ywsesoq96CjSg0G6rttLWifNNnCApvEoIxf7TjUjLWJaeaqkoDZIf
	v7gg6PSFKoSLfNAlaTz7Vr2uBX1V+oc4AdCB+12lFSuKB4QF/XqhDPRYyr5DQB00DmiDNrdZd4h
	ZJf8zkQ4/DZiK/kad3iZgBIxQIqwdaJ+yVOiu9aszMylp5Qlw28NF9g4pHYgr6fRVTqLt5yu2Mm
	2DBB2HvoDx8+HvNBPUy7eHQhoqJ/XoRVcT6aa4Jk47Um66mm1kNuKNhJjKGuzZeM7JsEW3DwfFf
	Qx5CXBv1LuMktCqxg1DDjh4KxTjwGzgh+zERkg7hCmS1a1TqCQofmzCMLR01x8XnSO1jRI3w4cz
	E/4oQjX9uI92BO1xoeGnwyZORFqc3MsDY5LJ+wx8FIYc7S66MKSEYcRxeXL2z7+xucALBrdZ79D
	HYAp++X8koIclhqt4kS936jvS/Jj92Zmi1BiC3yHmUJjkGTy/0folIlZ/xl7kmHi48VonNFhTkl
	M0WfBcFidu2wde4TWgZSBppvCsqyaVr5KASaLHPHKf2MN6/IhgFbSiqjqchGEst5geILI+j6H
X-Received: by 2002:a05:7300:72c3:b0:38a:b324:3aa8 with SMTP id 5a478bee46e88-38b27839c19mr37704024eec.11.1798655772826;
        Wed, 30 Dec 2026 10:36:12 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d4f4535c9sm30900724eec.5.2026.12.30.10.36.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:36:11 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Philipp Reisner <philipp.reisner@linbit.com>, 
 Lars Ellenberg <lars.ellenberg@linbit.com>, 
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>, 
 urezki@gmail.com, drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
 lirongqing <lirongqing@baidu.com>
In-Reply-To: <20261230061705.1899-1-lirongqing@baidu.com>
References: <20261230061705.1899-1-lirongqing@baidu.com>
Subject: Re: [PATCH] drbd: free the old resync plan after an RCU grace
 period
Message-Id: <179865577167.86970.3709032837323202787.b4-ty@b4>
Date: Wed, 30 Dec 2026 11:36:11 -0700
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


On Wed, 30 Dec 2026 14:17:05 +0800, lirongqing wrote:
> drbd_nl_chg_disk_opts_doit() publishes a new rs_plan_s with
> rcu_assign_pointer() and then frees the old object with kfree().
> Readers in the resync controller take rcu_read_lock() and both read and
> write through that pointer (fifo_push/fifo_add_val), so freeing it
> immediately can corrupt a recycled slab object.
> 
> Free the old plan with kfree_rcu_mightsleep(), the head-less variant of
> kfree_rcu() that needs no rcu_head in struct fifo_buffer, so that the
> object is released only after a grace period.
> 
> [...]

Applied, thanks!

[1/1] drbd: free the old resync plan after an RCU grace period
      commit: 948a860b3f23ffdb46457a8b5eda9822a687c5c5

Best regards,
-- 
Jens Axboe



