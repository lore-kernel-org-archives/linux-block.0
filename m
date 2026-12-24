Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126732;
	b=Px7VXXKrDnOAmvx+9h5j9NWfwaYf76EQZkBVIqFwAiLbtEihqHdb4pSYPn4dIGbPwxHS
	 ngFu/cvqi6AetqtVAwfnu4qo1Vxk9N0BruIgsuta3HIo9zbqWgRGimgaykE7F45uGq3IY
	 0MtqKnvbTp627GErp5Ee7m2eH9K+RrX+luFDRjkJORLO/cfw5tlWJuYyBOgm9yzarML6i
	 E4uGnalx2aJS2BdWDr4P0uVePl0/nWwEbsptOUgodSViwhfCsX4tBOak/4G0rznBR8Z+H
	 z51hzHSXANCgLoJVfqd6/fXRvSTdMc9QsD0hJBkjDopKRJ1xUcKyOIhEZylJQlKLHMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=K77TOyENdKIrSDmB7wQ7wNvRS1j9vMtK01qVgb72ESo=;
	b=WwshqfJ7XRg/RFITN4CLeQEyARa9c9jZK5dpT825xtxBBFG/w6UhWhsbvhOoLUdJMviY
	 T7uoQDi50+ywmA9gTHpmoY2Q5Kj3PIsRAiJJqUpmvrxqAvDARE9rJuQdEAxDl3CEybIcw
	 y+Fls1Bse4P7Q76wfwO+GX6rn5bIxHfDjQFsQY/CHKHQg431c0s4WaDti2qO4IzOBgnKA
	 8hNGP1i/SLf/1IUTHKL98jAgt1l4cFul90CrvvD0XWFYAf8avK0xmgIDATmPcwu8YORiF
	 ujwsvoRvneyFsGHXrO2n/+SakliYqDZMIh3z5CqGe7iUd7Z189jpPIR9HO3saZ95tYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="xM1rH6/J";
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9462606A31A
	for <linux-block@vger.kernel.org>; Thu, 24 Dec 2026 15:38:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9462606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=xM1rH6/J
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387486ad5abso5264289eec.0
        for <linux-block@vger.kernel.org>; Thu, 24 Dec 2026 07:38:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798126731; x=1798731531; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K77TOyENdKIrSDmB7wQ7wNvRS1j9vMtK01qVgb72ESo=;
        b=xM1rH6/JsPnjiKdcojzxYKFEbl17YrQ81b7lO3ns44M116xAJ4wZ70L51g0/RQ9BL/
         b+nyoHI4jm/samvjcOS2EdD8Cwv4T5EmbBkfMo7suK0kNV4jSc5WWKvRn3VZ+OIhfLkJ
         Ii732vrEeie9E08Xc/WyZ4E/0YJn9KFEogXAVxzBsxDlJSVAwjaF3w0y4Qw2d6xs3HQm
         uaqEeJQFJ0Ao20cxBA7rbOc50iH4wj+TLGRywQh+Zvfx8R8wcGPdaeeOipXEmRD+Ptu5
         +dv3FGd8s+1MOIjgBQPCHKPrpX+SLLaMBLsouvUz8VJLfT9E6D21ebZ/nfXwUZIulTXV
         RNiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798126731; x=1798731531;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K77TOyENdKIrSDmB7wQ7wNvRS1j9vMtK01qVgb72ESo=;
        b=OqM6TnV7phTXJRcWH7mXwWpLEQi6qsaEr8Cl1XQVkO4uH8aiyyw/4hl433vYEiE80z
         3ruqRAov894QrwCGO8ZnIC4/tlLtUqBHNhXd9ZsYZZoxXFZLv7Wyzn7kfWSTVn+cS2bh
         iLFnygb4bm2nuIwfTAe8XTiqhpD2Pe7Pg7H0XOVk0aafRiGCSa1HmMXI/VdxQTJWt9sJ
         NxUf2ddqM8rd1Z19tlbxXtMK34qfkAR7UbHT5sbBgv8fDQ2o6caWmUqE3rpLh3yDzBHH
         x1CrFtqXIjXH6WNhF6GfaozwOQWlIxpmt2RXp54Hbe0ZYtrK6ujmnaZ0afIqlm1osBmj
         /Z8Q==
X-Gm-Message-State: AB4q+uEBue1bimCqh6xe7R7bkUvx+hQL7aqdNG2+yZHvXWHu+tQH/5R7
	cRVaf0XbTDYVEaohoblhHksE6MqlD6BDM1EoNSSkOk0IeKfyzKvmTA4+ljclV48nqZTeA21EGWr
	ZBFkc7cI=
X-Gm-Gg: AZFdTZepSMP7+tmqzcQMpKlwXHF6VhYU3vzz1unT4FZDaj8hbHVg6xsQrKFzoX+bVll
	rwS/FEgeQ6wGc8Dig3+ivtqfIphJO5gwCPG+mjkJtlzl6zFild9BYARufxC2Zujshj6sMLaOWSq
	i+6weEZihAMyfDXanYUCUFSPPphzmvIsrDXx017VzyU8/hSZJb5iQt20AMfZaCTJFRm8VhUIBWw
	1nsOLbLPn0d8PLAwPDY4Ht6VppTfEf6ebXO5c5cmolGFaRrgLpYDYGzXbt7QVB5lQs0bJf5nZ9w
	N5HSqFWxDY4qcLkuYp+EWFPPycetFd5VgMi9o5I8s2P1c0vJogOUCVlCbUEYFRmH3JvmXEtGV3e
	lUPfSgToTzZc2EpdZyMEBpzIOq9+E3BI3nLMdy3wEGDIXpi3BnQs6S8+TZhv4NhSkabpNmfB9jo
	T9EJi6IWMMO30RNvVMGi/YlZIDh4C9pdQenwjIWUzKUsnDc6BRI9pAhbcQNZlSDKt6tiTd8Eiw6
	Y83pOqqMVkOsylGOtL71+u2ujVANitWbxkocvfC7UbcLuhy4ddLw360jEqZHyx72/1WSmKqWbIu
	l3d7P+x/9gbbWmfq7UzPMPdB65rSSFsiLkE+X8zcUYcGmLp3zPWkeO6e5i+DEJJmT1x2l/hXvkY
	YK/0j7u47xQ/velRU1Qjo3ZJ45Huo/2CjDNWkh7Fh1lotBdeRK1mejV0MN1DTkWXa03dIFIxZ
X-Received: by 2002:a05:7300:6917:b0:38a:c571:98e0 with SMTP id 5a478bee46e88-38b27877a58mr11531055eec.25.1798126731026;
        Thu, 24 Dec 2026 07:38:51 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm49717087c88.3.2026.12.24.07.38.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:38:50 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Muness Castle <muness@gmail.com>
Cc: linux-block@vger.kernel.org, Nilay Shroff <nilay@linux.ibm.com>, 
 Yu Kuai <yukuai3@huawei.com>, Ming Lei <ming.lei@redhat.com>
In-Reply-To: <20261223-preserve-nr-requests-v3-1-86881bbcd926@gmail.com>
References: <20261223-preserve-nr-requests-v3-1-86881bbcd926@gmail.com>
Subject: Re: [PATCH v3] blk-mq-sched: preserve nr_requests and async_depth
 across nr_hw_queues updates
Message-Id: <179812673037.143767.2020725260596482109.b4-ty@b4>
Date: Thu, 24 Dec 2026 08:38:50 -0700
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

On Wed, 23 Dec 2026 11:16:59 -0500, Muness Castle wrote:
> When __blk_mq_update_nr_hw_queues() reallocates scheduler resources for
> queues that already have an I/O scheduler attached,
> blk_mq_alloc_sched_res_batch() calls blk_mq_alloc_sched_res(), which
> always sizes scheduler tags using blk_mq_default_nr_requests(set). On
> reattach, blk_mq_init_sched() overwrites q->nr_requests with
> et->nr_requests, and each scheduler's ->init_sched() resets
> q->async_depth back to the default derived from q->nr_requests. This
> silently reverts userspace queue/nr_requests and queue/async_depth
> tuning after events such as controller resets, queue-count changes, or
> resume.
> 
> [...]

Applied to block-7.5, thanks!

[1/1] blk-mq-sched: preserve nr_requests and async_depth across nr_hw_queues updates
      commit: ed11d728cf3c2a9223f8bf2ef2b4970afa7a44f0

Best regards,
-- 
Jens Axboe



