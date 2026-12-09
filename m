Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786521;
	b=Ycy8ytfReCZgjTBlRZmjRTteYCY/sXgTzTFISK8ug38JPUIm9e0jfuG/Bbk5iVQ+TbtS
	 2/UOkfWeX1CGmdv0VHjExpNAh5ylVOvu7rsnsnUKLv5xy6DiFwuFsP75BsRy+SE6Y/n5H
	 iWru5OqO6o7j0WCoDfrWg8wQd02l7arzV+qLmgjNweRCDr+kah3K0pzmFZaSkIZdifT0T
	 NMeDbhT0jd0QnyT3dsxe4tqQiksfh5NRgfgw9pvyb83477ZgPr5P4dvPr8f4qNbul7uqK
	 awtcGBriSFLU6z+WDIyJWp7FWmjAOqZ3MYv+bb5lCXo9j9baSSmsaHO8AaJAJ2lrajQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=tbuoMMFY2XdqZDwE/NwFXYdwf0kW3VTo3NjOIIsFDyE=;
	b=EFkVk9z+yJ4/D+Me5nWT1ZZcPGz/+pc38ujnbtTK8Dv15yioKv7rrxeF0qdFijHup0pN
	 reIOv9ZiwOQ7LHPKxfDqmoJ7IkREPM/WumyG8MK6n1y8VRL1Wt9A4m5gNFVWPEg9zDiBp
	 nygg9vH9ELN1zde7WW6NKg9N3LzbEVXD+uyHqp3xxFzOB3GYpJuEwjkSRshvaIKuaq0s4
	 dis3WyupoX+5YzpaUNSdD4LNU3ni2TK+JbjO4HtpT7sdrnoWYGrTp83+pAUTyAyATlpcR
	 MwMpT3Wt+kNmaPKh/h8mHknQ1p15WPFT3h1SVdiDN7VTUpBphK4bqEONk5Z1Ty8PuJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=SaS8lEwX;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9696606A338
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 03:22:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9696606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=SaS8lEwX
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d5f9938cso589142c88.1
        for <linux-block@vger.kernel.org>; Tue, 08 Dec 2026 19:22:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796786520; x=1797391320; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tbuoMMFY2XdqZDwE/NwFXYdwf0kW3VTo3NjOIIsFDyE=;
        b=SaS8lEwXyakOVHSEesSmyK3XEjV/7q6nWN6ENYVcWaxzeMa0jF9KPsj6rzR1CjdFTr
         GKDgG3lh/dQvcoGZoVT0U3FkqJJeJ9+a3E1IyVnsKoLP1tC0zFlQ50b5Ow60s1fAWU/I
         ILEFrMyQZbOdIPc08/QQuAK7JJ/TzNlJ21UeqMqtNPz1KV5L1QOWJfahCtvfPGH+jnb4
         RVeCv0eRKWR4v2dGchYLMluU2cC1v5eEz7LAXEh2eEdgjyeqtf9sez7KBG59sVF9U8hG
         zufjW1/8jn6uJDnpWgyOPwDsQTxFsec4diTY8pSLYZJ4WKeFD2fnjS13e1z76Q4a87iR
         krAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796786520; x=1797391320;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tbuoMMFY2XdqZDwE/NwFXYdwf0kW3VTo3NjOIIsFDyE=;
        b=05om4OAZP/0Z7bF0JHBlWvp9gvpHcBQgGPGhmw6efy4icpAJZ0qN5ATs76QJZUrGGR
         xmfwwOZikvshMH3C306gd5suqZV4aBwvKu6UR7o++xqROiAmC2olpdsh8fLdwkXF+HoB
         G2mB7DCy0+UNcNSnM4g3Ndp10jUMjkrH6H1tS1pKOWjMCm2jhI8UVI/GBIuRc3WJapsC
         /XiOkyDkToYhsRQNKncXRRW1DO9tlx6MF8CJbC/RvhFx2AsZZT2gXX1pABdDkv5r5/PU
         orcofVboTLgwmkMlyqcLZqd/jnjgpRJyKI3a0t56dl4cWu6LLRt8tl/eSOEFBVGrCSEf
         eVXA==
X-Forwarded-Encrypted: i=1; AL+hErEgprbiCttfhida5Z7Xlqa2e+GzS1xB+vo/zKduwOvMeIFv8KTxodPI48jH4UllGnxYHjF1CuZ12Dhudg==@vger.kernel.org
X-Gm-Message-State: AB4q+uE/ZMUME4clVxpM90YxcmJkIn+24jH9NmZRLDifIz7lBlYhkjAK
	H2AEZjDF7kEEx8YgsnJujrl/tW3bjRBGTWA33YUKZxf83XUnZYBfhEuytZb/8imXjGM=
X-Gm-Gg: AZFdTZeP5UgWXoN8m8ie77x9F8bt0ticc2L3KbwT9uDtyiM334KTrcLZNrIjCASrbTR
	xhNXfnhPbEJWoT8+HUY7UcoVmqCgogPmMC050SiVa5fbTbsYyjbff2lVRlPuQaAsCCfOUOvvqLB
	QZxekvdZe4j10XIHO1glM4ZGt2JXwe0BVKR8LtCtbebhKg5LjLf2tLicW5BpjMNe8vjiSeiX4ML
	xg5/uVqhnJkXh7kdxkicMz8pqbEU9msHQysqkN/kehb5MCFDNrXeYrfipIYudQN+izA9Mm/5hCh
	TlzuBt1mCr2+GLjNuEAc8rvl/eo2VvmV44yRAhg7oFSgiPQEuj9F1b3nqqQRkUoZ7Wp+mQ3tSqv
	Dq2Lw85KZgVe+oZHxbpEo/2WNNHzpH1IDtz4tyB07CXUA7H/XVOxNgKLVdAaMeEY7NUDH3rZrov
	SnZznLYGEb2QTWIZKTkBqUOxRdrksL8dXHZVKsc3tObKo0wGXFGBP+R4YUbWL/oAYHX54opP4yZ
	tyZyy87qxaW+LnO2I++kCaH/yZMHL/EqeQkDpD4nfMAJ9E9AyRuIGiC49eE+ylCcKlFjhYHaZtf
	/vQRNk0pkPuo1lkn1bA48dzCWq9kA8Ud04HP06y3rwDidBEO7JbEFl8IwAUgxDLznftxzEM+wpI
	yNZH+uIIdU8WjAwdmZXMsWIWcM86XPnhhYig/5rmGU51ST8jq
X-Received: by 2002:a05:7301:6190:10b0:389:9758:295f with SMTP id 5a478bee46e88-389bc61d205mr1239211eec.29.1796786519579;
        Tue, 08 Dec 2026 19:21:59 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm6626247eec.3.2026.12.08.19.21.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:21:59 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Bart Van Assche <bvanassche@acm.org>, Tao Cui <cui.tao@linux.dev>
Cc: hch@lst.de, Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>, 
 cuitao@kylinos.cn, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
In-Reply-To: <20261208092202.618500-1-cui.tao@linux.dev>
References: <20261208092202.618500-1-cui.tao@linux.dev>
Subject: Re: [PATCH v12 0/2] loop: defer the queue limits clear to a
 workqueue
Message-Id: <179678651875.15559.10607655893228849950.b4-ty@b4>
Date: Tue, 08 Dec 2026 20:21:58 -0700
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


On Tue, 08 Dec 2026 17:22:00 +0800, Tao Cui wrote:
> The loop driver clears discard and write zeroes queue limits straight from
> the workqueue that processes requests: a non-atomic struct assignment
> to q->limits without freezing the queue, so lockless readers such as
> bio splitting can observe torn values.  This series fixes the race
> that the in-tree XXX comment has been warning about.
> 
> Patch 1/2 defers the clear to a dynamically allocated work item on a
> workqueue shared by all loop devices; the work item holds lo->lo_mutex
> while it updates, so unbind, rebind and removal can not race with it.
> 
> [...]

Applied, thanks!

[1/2] loop: defer the queue limits clear to a workqueue
      commit: f0b1c786ef500e6d9f9a3085ef9850d75a54ea58
[2/2] loop: report only the first unsupported-fallocate failure of each mode
      commit: bad44bb1d8f5df8198abeaa054f47ac6b75080fb

Best regards,
-- 
Jens Axboe



