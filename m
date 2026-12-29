Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798582503;
	b=pIY1XCAOX22Ena4AqCmzWX17ehOQiAng4wOQfOEA295S0bHHAGdFLnbHD3HMg+vpOp2j
	 J+R5ksbMRJ8pPr6sHw9yxn96y3jhw4A7yxLeaj+RNO29hnh24wpT8sbBrWX/vnjOyFaIB
	 jBYb+2fJsqpNjXn9RGOcaeYUp1rMxqS1ZK1q89QOGNplH/lDpdL9Cf/Fz2eE03bYzAfIL
	 mII3+T6Pb5tV5+gNHFn4gu0w9ddQF6HDpJoFZY/JZY73LPLs1M2fMWN4HYbj6mbc8uUI4
	 HoItuNszuppjAtHS6nwOAVyT9QWcZhtGqv/PJzJ9p+2kfqBJeOW5FNAfTZZGUHBHPvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798582503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=9xdLe4H85dUa/u9y5+UWAOEFZwVfz1gGubiA0zPgM64=;
	b=a6Eh8GCjr2xYx+j9CbxtpF08hpiwDDH77spgrsCbzrg+TUG8+gUEIACPZdT/K+MpgL2L
	 f03WzAYIJm92NbwOc4+XlSGjCNVBJGZg9rXqlLmSMmamsra/IB0k63tKGufHuH2ys1NlX
	 uDI3jVWxYi87XZgi0lWyzqhR7BC7OP3T3isxwIVWlE+DM9640B2c5MphXi6dbUKxuK5Ux
	 7MbHOT7rktcuLiFupHUe6w4VcJhUGk8LXJOYY+MAv5aHbtrUe6LDdusC7oLKYQK6U13u/
	 4ZIDEvLG8jqjH1GP0OaMrNMB0h9bpmMPyJYQwQHc5Idig4OX7yxMfGIBwBlD60TFLag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=RfcVuMza;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A787606A684
	for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 22:15:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A787606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=RfcVuMza
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38ab8092b33so10204148eec.1
        for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 14:15:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798582502; x=1799187302; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9xdLe4H85dUa/u9y5+UWAOEFZwVfz1gGubiA0zPgM64=;
        b=RfcVuMza+B9/9AEa7owyC1suxDpaKd19YCpgf6NsPUvqmC9zS2Q6FyfM+GcFqxq0T1
         vlOlukFsohyPkY1WtQjV2gXeGqAyc3il+lA6f098pCVO3ohIZZdIH/FmqwYFi0d/TBin
         ZwmMbynhjG5ex/21VihM9HjMyATUHfLWCThffzcRJmQs5YSW+eel2HqCCNqfcmZDNIiv
         olmGPCFIl/R6BcuXulifpzZOn5+0dw2wfyhALfz/Mvo5U/XNAK/hypY9Z2GZwARIFuI+
         dm9x048HbKroypdYQP7+gw9SkWsEFQaiv6t7C9ZZ+cX+O2qPscBJSzxVu1DgJUUyeO4V
         J0/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798582502; x=1799187302;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9xdLe4H85dUa/u9y5+UWAOEFZwVfz1gGubiA0zPgM64=;
        b=KO2f7FsBi2wcEI4cSHCeIYZ6qaCMS+eIYuCgEsx7eBkwqKF7d1bhFdkojk0oYvhhQM
         DUQ0tv/pb5KaKLn+79lro/DsiuKr2H/5qVKTCsqYwCkPIsGs+aLVbPWjTITmWwoIfrfi
         /FTJ87aCdvYYz9vYu9SSJ0V6l2dXFsj3DvzawP8T/u0HZa5tNtFVztnoFmBh3v5AKNkZ
         +B5MMGRxh06LYx4dMTB/ANnROfBsGjga2BQoBoSYVB50dYQB2cBHR4w/X7yXu8B40mTB
         MpOujQlOSmcyhFpy+BCdl9E4xGGITR6/xCi0A0vQCkOexxEoRBz+coFsm88SPejiz6pc
         MIXg==
X-Forwarded-Encrypted: i=1; AL+hErGOjZmW+EGsJZ4PEaDSrg6b87zoeZ+HQLKHQEg/NWFBXMrrCyAfbRSszQXyTh7GM/44VJbm6GSZFMEzSg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEV2NyBiGnRJ7n2a/rs0uXX+PEG43H4NutypdKnKYh73tXXiJJO
	NSI5ww9JKb4X5kRvnP58FjFkiUDfYaHl97lpUyr2ziRlGCGyZw9eqOpDWX4MJNlgEAM=
X-Gm-Gg: AZFdTZdkbmt/4tzt/+28bZbZBhTo/yFO1rIo1Hq51N2TkH48o64ETOVbQb7OjcmTKlX
	ywQ/8tsAQ8P0pXG7XDklPmzG65/QGRkuZ+zIaWqX8Mt8GkXkrnX3gToKxdInwM0WteiaJHAA9eR
	5qT/Lej3o3m9RTxsLofOiyvuoac5G1ZDx3f5ulk5UPa53NTuA31prOFmeZC7gBeUX8BJmV6eBgE
	6AP9YpBL2veMH4h+lXZ9edDETfGWRz6WZ8KEYqEAy0pItW53F0CrRCXRNlc34vFcpl7qUGFESPo
	+k4O/YtZinRzAbgpPiOkuyb5ogk4eMg91ZVa720xNIABGJ+uLogldx5XSmBaOq7dSfFLrhzPUpl
	uiwjaDQ7DlCW/wH89AwfrVMUej7Ufg4jPELwWjJXv13/cBOkUxW2JNV6iWDENPojNXtiaApIyTX
	ClrGzu+cqWUumUAY7rgknSjgWJOdnPbgq5vze9/mPt2ltJqwKkZ/v5OL0V3eaZtX/CLUDZu4aOZ
	JBZNk/MSbT1pQwLPC6CqgocvUAeLv/xv/qkWty6jaaV31i+5ZoJUsfZe2FgdRPWhAnAX9+w4Q4f
	jdfm1L0SCiHG/YAoeV1iq9P10VPs1vzo5re9vX+YmUUUydT6aGEHIakFq2T3bnHEDkmVkr1dpxS
	Aj9TJt6RUdi5ea9uljoeRibEekofuj7nP1xNM8s6t/aorj7/REHie28tI74ElLlF32ue7m4/q
X-Received: by 2002:a05:7301:4195:b0:386:b894:f6dc with SMTP id 5a478bee46e88-38b181e771cmr39169592eec.2.1798582501674;
        Tue, 29 Dec 2026 14:15:01 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm45547849eec.26.2026.12.29.14.15.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:15:01 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Tejun Heo <tj@kernel.org>, Josef Bacik <josef@bacik.io>, 
 Yu Kuai <yukuai@fygo.io>, Weiming Shi <bestswngs@gmail.com>
Cc: cgroups@vger.kernel.org, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 co+810e8f3d667f9bed@bugs.sh
In-Reply-To: <20261229173423.997527-2-bestswngs@gmail.com>
References: <20261229173423.997527-2-bestswngs@gmail.com>
Subject: Re: [PATCH] block, bfq: unlink bfqq from old group position tree
 on move
Message-Id: <179858250051.86026.1446097035403929532.b4-ty@b4>
Date: Tue, 29 Dec 2026 15:15:00 -0700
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

On Tue, 29 Dec 2026 09:34:24 -0800, Weiming Shi wrote:
> bfq_bfqq_move() only unlinks bfqq->pos_node via bfq_pos_tree_add_move(),
> which is skipped when bfqd->nonrot_with_queueing is true. Because
> bfq_update_hw_tag() can flip nonrot_with_queueing from false to true at
> runtime, a queue inserted into old_parent->rq_pos_tree before the flip
> keeps a dangling bfqq->pos_root after bfqg_and_blkg_put(old_parent)
> frees old_parent, and bfq_remove_request() later calls rb_erase() on it:
> 
> [...]

Applied to block-7.5, thanks!

[1/1] block, bfq: unlink bfqq from old group position tree on move
      commit: fc44bb70e4e451383dff101a067f0f99eb10b4b5

Best regards,
-- 
Jens Axboe



