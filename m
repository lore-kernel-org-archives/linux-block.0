Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655773;
	b=WoL/g4DL+ukEPKHZsnDrxmwOIWeHhqD/Y+d8yRuN7N0/hKeh52tlMVB88I39NdMTq2f8
	 K/PNnKn5bIyAuJdZ2nChZQvFw6THGrH3nsrVF8yL6hQd7kBroAWqhBX4iRTkU1/2TarJY
	 EEdirbJNrYY9j6/qvx1t+FKdC1KKBC1SmahGhU3X4FbbWTpKSyMdRsPTrRPe1oqed4VnZ
	 FbNLZ+GoMnlzxKfyWNGfqnyT2clMieGisBr5wZHBiPSNxGhs1qyc3VBQLGof2hxH3Ln3m
	 mFqwtLeOwD8emqm5cBACgnHSVrj3wGWrD7JVe2873302jyO1wISUHZl6wpOBtIan4gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=8tYOHMPPWVVXHaEqERXM1JAC4sIKQS+ua+kRKpDjRUw=;
	b=4UaytRopv/uSh4DE9PvW72BxJs9NsIibQcx/XBzixa9koZ6T3bi1eXUTiQs2BfCrBCV2
	 MvcKwHT07PWdDr2G6sCEQdU8LNMlAPpHllwyelTe5WahGAzhwP0pA2WAo1HUGpyHgAwhF
	 v2kdGsNaAXA0WHm3bNzEdXmxpgLJF/Kd9f/eFKYf4QJUDWnmnqjtMLmJ0lrmVENhmFH09
	 64grX9sNbJTqYM9bRIgotKKZPtFy6dQn7Ftqwde9pBk9qXvC4rgLTqGiSgtZY8B1nAK45
	 vSx+A5j6LTutIda18UnO/wYEZ8ev/tKBMZit3D/80Wy3UaNOudDiQ0EKBZiil23Uqmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ngqfW76c;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83964606A685
	for <linux-block@vger.kernel.org>; Wed, 30 Dec 2026 18:36:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83964606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ngqfW76c
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso13472479eec.0
        for <linux-block@vger.kernel.org>; Wed, 30 Dec 2026 10:36:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798655771; x=1799260571; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8tYOHMPPWVVXHaEqERXM1JAC4sIKQS+ua+kRKpDjRUw=;
        b=ngqfW76c2qR8VahJBaP+1TH9h7iAbAAzhsFCjGjgcpZ64/iWc2byftUqs8nFmw5jzT
         0ZqfWlVuS1jIcLO0PT8V8XheH6awB3u05qSBH1LvZtzG/z8Kt3f/R737PyI2EcoHfNJ5
         iRjK7YGfSULx7eUuL/+gF0LGa95jGeQQ50LotlpdtQ62J6YDk9WgoW90oc697ZsJBUX4
         jzsA2kYglmlNTCIXHLhLaME4tWwjUTm9lCpGJEP7MJLLE8H1kib62ee5Pw+zxiFdglTo
         zfV620cb7pgFvPTb5BCFbeF4a1SMjJceNLEfJcHUPbK5xfM7FbUK8/GmplAvPlLw61bF
         w1mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798655771; x=1799260571;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8tYOHMPPWVVXHaEqERXM1JAC4sIKQS+ua+kRKpDjRUw=;
        b=K82jYAnVagUK0+4ehlf159zevRNXnRAJSWuBoBw1A8YXQki3ZZ7EWEUe84/nwiVkue
         pClSHCHrjaA6A3aio2615NoOjx6ALi5c+Eaa4HCr9AgRCaI1n+G+dsxP+et3D7nNMYTE
         tzD+nsrpvjua+uDGKO4KQX71jfnBmlyoKPxqmz5W8DI2AC0OqEAYwNOkDrLzV6xBWNBq
         GlIP1SiMwJR/6CSBDJBlGJBWJjrzYsGgHocjiF4lh8J7NgI2aq39cTbR4WOZcE6ZuxEW
         lM+FWO3g4qGDPhJ0C26ZCxvQZHMslCOCzliwNmjo3ncv7Pwps+RH6SgL/i+n6QuwZvY1
         XlOw==
X-Forwarded-Encrypted: i=1; AL+hErFttV9FYP0c8exnKcLrcpU1H5ICwPP9hjTt6h26jcTetVNWLNiIflSqGUkVViOxLxjmAX5ZOGyEF8lsIQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEKu9ZfVzOWW+gayNj2Z1sYaQ89hQo0GcI/KWQ4NQr/YbtBbW6c
	sUXa7Cni6Fh9B+03EFU1nIv6tH9nFndCt7RxPUJH1SBrGT23D3AvPmOWkHYO5oVFloN+kGmutt9
	G9+0ziq8=
X-Gm-Gg: AZFdTZf9zqUqVxaWDwKxiK8OiqkvJbP1rB0PU8nZLhiRLknzlyucqPWJk6xAc+bxPvS
	zzEseCOLHqQtALjnrBcJERLlGLajbkp/2z3XS/gxmMQxP+GL3G+t1B2tlQB8WvRsUgK7F93bdOx
	WdWpR3jPF8/SmJIwfrgMbGj7j0eOZZ/KOEuRC6/BR025nhHY4W+eg3xQXSAyGOSt/Tf3qXKw2EH
	b4pTYCQ6vqoFdUW2dgkAV5F7E021OuHPtNxUzoecCbhLz4tU5PzZyP6fq/oVtlwIh8otacZmfVs
	6wMBNRl/30qoVTiUFJSoNZRh9xjIAb0dJYtqkYmjSEeam6UG4eYmitnR0tTGWIc8G9NsP/lcS4O
	2dpQ5UWF2YxIm3PBnH0C+TjOStGoQihkmIP6ZMeWst6oaaf3V1BzWjPoNI/vpOugG/7H8017+oq
	yoK94UJI/JthjQK8f4mDojHeTxK4ZHCZjogiP5e1a27h1B7YeOXtCb1Lq5hCIvUU6l1fXBnjR4X
	/cYJ7QNcgFGFN21yEtMufjlkqOfBYMWHq2rL8auACEmPEF9noIoDUxxGDQvgCFBib5rCI+jNChD
	64uaTbRlx3D9sws38QFI6eQ4zre492NbgpHGmJeZb0u87B9XkrpA47mWReW8bI2qBNVnzFe4+Ct
	1LuPkT3w/Yh6WRz+B9Ger82v8A8WHnStsAB9jkMIdJSVCgQ0wZe/PF6KWYwkaJhanOMSVEq/p
X-Received: by 2002:a05:693c:41dc:10b0:38c:6400:f717 with SMTP id 5a478bee46e88-38c6400f907mr26133704eec.6.1798655771535;
        Wed, 30 Dec 2026 10:36:11 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d4f4535c9sm30900724eec.5.2026.12.30.10.36.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:36:10 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: philipp.reisner@linbit.com, lars.ellenberg@linbit.com, 
 christoph.boehmwalder@linbit.com, Syh-Xiong <1850029304@qq.com>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org
In-Reply-To: <tencent_CE30CAB98F2FBBFE2D38F4F37D9EB80D940A@qq.com>
References: <tencent_CE30CAB98F2FBBFE2D38F4F37D9EB80D940A@qq.com>
Subject: Re: [PATCH] drbd: fix net_conf TOCTOU and use-after-free in
 maybe_pull_ahead()
Message-Id: <179865577044.86970.14346393229418084473.b4-ty@b4>
Date: Wed, 30 Dec 2026 11:36:10 -0700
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


On Tue, 22 Dec 2026 10:57:06 +0800, Syh-Xiong wrote:
> maybe_pull_ahead() obtains connection->net_conf via rcu_dereference(),
> reads on_congestion, then drops the RCU read lock before continuing.
> The remaining net_conf fields, cong_fill and cong_extents, are
> dereferenced later, after get_ldev_if_state(), while nc is no longer
> protected by RCU.
> 
> Configuration updates (drbd_nl_chg_net_opts_doit(),
> drbd_nl_connect_doit(), receive_protocol(), receive_SyncParam() and
> w_after_conn_state_ch()) replace connection->net_conf with
> rcu_assign_pointer() and free the old object after the RCU grace period
> (kvfree_rcu_mightsleep() or synchronize_rcu() + kfree()).  Once
> maybe_pull_ahead() calls rcu_read_unlock(), that grace period can
> complete and the old net_conf may be reclaimed before it is used again,
> resulting in a slab-use-after-free.  Even without reclamation, the
> congestion decision can mix fields from different net_conf versions.
> 
> [...]

Applied, thanks!

[1/1] drbd: fix net_conf TOCTOU and use-after-free in maybe_pull_ahead()
      commit: aa718d5391cb382c59f97da82431cc6e5661ad58

Best regards,
-- 
Jens Axboe



