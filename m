Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786526;
	b=lYzyQ1mUqT/1QJl1gsv9DG8T26iN7eau4fw70xMxO4umbr9zcTutDn+1GQJuCoEzGJBj
	 5PQCWY5qUfn3/puXCP+zvZkSNGTC9c6IDFYVQZfgjnvMFCW6f6DSlOXyT/GMffYImfobj
	 cjugL5jO+Ejab1qhbjM5zUWg+hUGOiZgrrm5UTMo071GRnfXy+PEGLjYrf+gD1mQPLtNT
	 SbdkX4JyIDQWsYF6ckRRHnHLCc0eSZCAsYMMVt5S3eX1CFZHRHyGEsdLjVx/YARp3QWAz
	 V+VDDKIO9bg6qF+cnz/bULxjXZu6AINQ/RiOvtOwK2RHJOngibW8PPVDlQTjK4HJEFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=Xit+0Wy2DwthoWy7uDVPuVE+GKFVj0+HElpI64ZPTSo=;
	b=RiF9vjmCPOi60SO7psAnWL5bLhyDyLozvaSrpBm/KV2AGtFtcOAHy3ZBv/sE12mtEmOt
	 sFgwVHxmfBuARqSc/U/0RCCBZKuZNrtrCeE6It2WxMqqKCwzwpiFr2bTMjPXUN1aXKbQn
	 dmlhP34ntozbhJqifwehMATQpqhx26ydIYsMiEKe+soQQlKsQ/0u/kLmc1BySPc0nH1ti
	 4FNzjFHpOorvWBFjqkSwP1SYO64tJH7O5mWpwW75g2oJYhWQ+QRWEdBsyAIY/6fYAx8UO
	 kN+0tB03Y+ewRxYsnDa3610ON4RNEGHQxAvsreCmjIZKnidV3iAdZbAVZg5g9CbQrqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ECkbcXx5;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A65BC606A333
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 03:22:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A65BC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ECkbcXx5
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-385c497bf94so949784eec.1
        for <linux-block@vger.kernel.org>; Tue, 08 Dec 2026 19:22:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796786525; x=1797391325; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xit+0Wy2DwthoWy7uDVPuVE+GKFVj0+HElpI64ZPTSo=;
        b=ECkbcXx5yUe2VSHfZOu0QgyPdKLlNQvn0G4a2jtn0cADN8Jhh9AQ3h7Cfy5aQnYq+o
         muG5TaePDooWDyzgQ04lXhM41X5khUYQj1NtN+418spLUerfKIzOSVx6i1kkPtQJ7UaT
         qIhkBE/IpU+SuWmFO40TBNYunb7OmAr0srPx9kB98THMTzn+Jjt6QhRvnObU0nzjTHlZ
         fc9uXbnJyQqB0uK6bOtcLaENLN7DH62XrW5jSSs+vBrTE2YDEZye1k9d31PRepIKIDP1
         ADirZxnuJ+PTwqM/7lCHV6MlbHya1mLMXqZVdhA6oHvTOeRpoL2A8QAZEVfdIoNlUczr
         tiAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796786525; x=1797391325;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xit+0Wy2DwthoWy7uDVPuVE+GKFVj0+HElpI64ZPTSo=;
        b=m0aHor5d506CoHPdI8K2LweV7EgSgpC3GSJrcM20G08HnYPZ3Wd9R1XhSTx7Dkw0gS
         VJ+QUDyiPEZsvJG7FT54SwYHdqY8zrjb9j5jtYZV+2eac19hsCG/YO+/Oic0Hjtd9hp6
         NjW3vKDrt47SBcXVn2jHdKHWFdKC+pGj7spPPK72cUbRv5iOQGP6P561IqF6i7uLXmUh
         Yll+PTVs2nrPvb7r6t3kfC7OHkMNwHSn8lvrpIjOlXb/W0D4ZB8j3EAVHPr/pvYi/H97
         5sGlvKADOzqjgIPYY1NYnL6PZixBANJNrCu59F6VAFVuVYMVRKcHP845zr6tH/3PiVvO
         ibxA==
X-Gm-Message-State: AB4q+uGOtOkDCOfVSYOe272DCihonfjz2dVBBDAcrn+xygxHFGU1eTXg
	kt726Zdp8JyGHGESIv6FEdMh5TswTMiXz8M9Anqj71BDbQqoghg7I1bj0q+dMtNVFC0=
X-Gm-Gg: AZFdTZfOtyfvSrJOfOOhEIjjI7B5sF8CSzn7fSNEjSK1m0Z9C+LnNFQYkqcfkkWCJSc
	QYuqNvCWcz25YQ1gsbZBBXfbw347HesXJY2yOVOWXizuLWo6JWySinwXluiMwFyZu1hZSTWng68
	nUbGC00DaReMFwsnJw6hn0IMiEjb+0d3lCH5n55hm0qjBsCPO4siqlJ8jXmuSbk1fZ9u2iHRT2i
	exOfofZokRXfFsGTUvhk805x2RCybBOIBY9pcUcrsac4S+RM+4k7Rh4M7FGwCCYVuozfLL23eMr
	pOqMBQ8pgfUGSbyZ9L09zO1pEQbkEHb8yNsphwqt1uHZe4QUcZO3SQSCFm1c5GeFtHUm7r9MUa2
	zc1e9IofNhObJXs1yMwG7SOXhUNPGDdV/ruUGrRH9DxJNXVxzlxhn0yEU/TRZzo8GnsmdYqdYwv
	hzji4FmONrnzuYEoAXblPwU4nEl9wYYJnxquZltLV6/a2ZgCsdJcmS/nWQ1OGQBygt/c39cD/Nf
	F2/8Hr4OQagCuIXWuzXt1IuL1eAW913gWxCYlvUJUqSga6z1slFPCFqfdXMq6SY0NxIHHjYM2dh
	hB+Lj/wvcB+1Fn3c5NvqQJcQaAdG8rsYWIFqsDzjPvCM9GTzYP2cCAOxA3TVqs9Ww12kgb1Kw49
	AXLWNyBT1B3wcarB/Mzd4jrCxkVX3OxhUw5rXn+GMP4YPcZEm
X-Received: by 2002:a05:7300:c8c2:b0:380:c3d7:c263 with SMTP id 5a478bee46e88-389bc408bb6mr1340962eec.5.1796786524672;
        Tue, 08 Dec 2026 19:22:04 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm6626247eec.3.2026.12.08.19.22.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:22:03 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Bart Van Assche <bvanassche@acm.org>
Cc: linux-block@vger.kernel.org, Christoph Hellwig <hch@infradead.org>, 
 Damien Le Moal <dlemoal@kernel.org>
In-Reply-To: <cover.1796422079.git.bvanassche@acm.org>
References: <cover.1796422079.git.bvanassche@acm.org>
Subject: Re: [PATCH 0/4] Fix sparse warnings in the block layer
Message-Id: <179678652339.15559.4369488354931321987.b4-ty@b4>
Date: Tue, 08 Dec 2026 20:22:03 -0700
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


On Fri, 04 Dec 2026 14:10:58 -0800, Bart Van Assche wrote:
> This patch series fixes sparse warnings in the block layer core, in
> blk-mq and in the block tracepoints. These warnings are caused by the
> __bitwise annotations of blk_opf_t and blk_mq_req_flags_t and by the
> __rcu annotation of struct request_queue::queue_hw_ctx. The warnings
> fixed by patch 1/4 are only reported by sparse after a pending sparse
> change has been merged (I plan to merge that sparse change soon). These
> patches do not modify the code generated for x86-64 systems. Please
> consider this patch series for the next merge window.
> 
> [...]

Applied, thanks!

[1/4] block: Fix sparse warnings in blk_op_str()
      commit: a10241f73274c60d5c1795b4eedd904b7b9065a5
[2/4] block: Fix a sparse warning in str_to_blk_op()
      commit: 3921ce17744b9fd4e7095ac77c8d6165c2fc504e
[3/4] blk-mq: Fix sparse warnings in block_rq_tag_wait
      commit: 88cb25cb345eaf53d306f3f72271dae2fb30670b
[4/4] blk-mq: Use RCU helpers when accessing q->queue_hw_ctx
      commit: a20537bfb33e6e7ae791bcbf29bffb89d8a2dcec

Best regards,
-- 
Jens Axboe



