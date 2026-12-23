Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997176;
	b=2/8z0sVedeqwfE03dGBK5gZGJ0+vs9ds8tODGF4BBl2Hn3n3AItAQ48G02LYdZ467Kbl
	 NgZt7Z60LO3vRP6tD3DzGql3uPSyumiLwXZyfTPs2K9eUpz0piaZMQzGTmFnCAs0UMyGM
	 hm/CV7yzcW995RRnn4geax35UORuZ/KoFlcZmcjkHQzUkh+xB7MRuxGI+w7nOm2cA9FJE
	 At+l229actOMwIZjEavqWuwcQnqYvW6H1lbRPfMFyw6bAu7G5u7vdzPs40dCkslHRooR2
	 Fja1S0uVEmCKj1wBL6t4ns97zdr98MpzUiYLm3XcME+rixpDmel1X61DhUVw7EICw/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=HWk4dSQa0ch1nE1cUtPuTgw9EIVWe5K8zzy9h205Dp4=;
	b=fh4nXv2KSB/WwxyRD4+4gCUI3h87mKcvDdTt9sv8tdgc325G8WD2vGlSAKgsyWkEahNc
	 MobtrD8JW216khV5RuKwPieqK7oYRXbhjQx8Mo66OfxQAQfqJyAht7nep6tFDviJbwyVy
	 WfVCLe/PGDs6bALCbeOa/8phNPLUJBX58sJzCJuoIp61vB09Gn7Gyhg1AZBiMNw1uLV46
	 nZnL2W7jpnTzP/zXE2Zgkyah7ROxWYITTQgVwHZGkVAz5mUHvYDRNsQfQeocX/G75aBbO
	 I4ZmN+iCbrVYR5GXS1ipdyvglUH5oRpguBZPSh7jimBNxMsUEnfkQxcx907lbeh0HRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=rPDwAHOw;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D573D606A31A
	for <linux-block@vger.kernel.org>; Wed, 23 Dec 2026 03:39:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D573D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=rPDwAHOw
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38d0f7f4e85so96918eec.1
        for <linux-block@vger.kernel.org>; Tue, 22 Dec 2026 19:39:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797997175; x=1798601975; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HWk4dSQa0ch1nE1cUtPuTgw9EIVWe5K8zzy9h205Dp4=;
        b=rPDwAHOwuc9FdmaSbiZVjqkuyPJdVW9v1E91EeePWFI9BfmIpobx5UeYeRPJsqwxba
         LX4LSfKi2bTWcR1CwGAisXns0IXY8YKjeBUyF1XoVRBHBlenxestorreYgeCJ67ZaLa7
         N+rP22Fs8eQ3R9zlyFOj5UgYUOBIXNy5o2fiYSbREchcPWxvsKuQjVXZP+1HNG8TDT/1
         SOlkKHtZzczPdGE4wpWM4UF/+AZlXESTX+Al9Pv2fV3gg69PtpuLLfqPvuIz3ENxAOJZ
         a30sV/O7efFsddqwqTB/W6iYhBHP3AK5tri0dq55cTnBQTuCg+5t0vIhT/8pdTGKX6/k
         m8bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997175; x=1798601975;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HWk4dSQa0ch1nE1cUtPuTgw9EIVWe5K8zzy9h205Dp4=;
        b=yaPlzxlkXqXq2f64zC3Gj0cXIWCbjhXGTuggK41+IEpop3FNhc8ni0zNvGCvRs37Iv
         E8Okd+hMOHjrV9gN9KMR9v0i+yCxdWxuAV8uLVPlsOBD7Y7vcfHcQVRWtabAfUN5uzco
         v3nM1/m91GJA5LiKqlD6sGvdqZZWxqGazyDNigq2wyXgqCIjiL14AufMxGaAaZ3HqHYf
         a0Qk06UkYtREppnuvSwN+ySfArd6vPZXO0T25AihlfYodUVUGQYAhod6fkV3cvhdgmUP
         hoykeTdTroHzn7/Ho5GU3dOMKPe4ZnxicodnuHVMfUHRormZLK0qogVl+JztvhXXicvh
         qYmA==
X-Gm-Message-State: AB4q+uEJVZo8aa6b5lq+KLgLEgKUkAA/g10vhp6ekrvGnrHsdnE1yj6O
	D4VRLNthQODz1DPNzBdMkScLqQi13RnXqHL88PzAx+1P3poKVh8CodFL+1WECaWeJ3rr3nFao4l
	k3eWaCqs=
X-Gm-Gg: AZFdTZfVcN6csy+NZfJwUtlDd0YAH5QXLzCdxyDxq4X+e/bpPExbzlRnGLAl8cObJjP
	jFfhJDlt3OZaczRX3d+uSTzNRh/SoY/TnqXdjiPlfFFJRMQs1yB+FTI/O58Ckv0GFgrq0h09IBb
	3F1FEisXNLb8raaNECEg81VfK66CwbjRqK3J3NbLhrNfXO78ZUBa1EzS5KVNUi2Qg0y9d5euJge
	pDb0rhgi4Dgq9hCKX0bnLlkHzVghIXxgD11uRJdWgDieF5Yl4wgYXrHLDwiJe9AN+T9NU3yiZRT
	c/N9UH1qNZptkB0X2AxwY1UevAeBT35yze9bpWQ9gOtQI2Bio0uNYMfSokhl2BSKsLJCoZr40A1
	vRxuVGl43fqpz9AyDa0hLTLliULiE8MGqFqKA8SYYREC+YKfXlDBqRh0lZxt2Qz8DWGGMwDp7GB
	neRNuKFRIPZ9haHVW1wRPv5onQ4XHP/PXxOHjmDbVcPYurXOEhMJOylvLnuBsGjohrlO5xKfoXx
	uCdzvHSUk5HJVDrqCaor11Z0tHUjioG1TZvYUJKI5cHhV1aERRohB/eK+tVR6IDJ2ujwdftx3Th
	2ExO2f4FB+E8oYJFO3xIy3tUcEQ9XaKPCgSuLfhiofNU9a7EjvDWx3490qwVnKbrGG0MH2Z1Ayr
	nIV6h4CubDVjt4JIvHD6X2gZcpW2VsNUp8R5Sgy7JMYibFDErEfGLspwmPoo5kQSkY8IEGy14
X-Received: by 2002:a05:7301:4206:b0:386:a75c:4a78 with SMTP id 5a478bee46e88-38ad4b287d2mr5838139eec.15.1797997174856;
        Tue, 22 Dec 2026 19:39:34 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm32445455eec.4.2026.12.22.19.39.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:39:34 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: linux-block@vger.kernel.org, Damien Le Moal <dlemoal@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>, Lingchen Kong <klc666@csu.edu.cn>
In-Reply-To: <20261222232005.301339-1-dlemoal@kernel.org>
References: <20261222232005.301339-1-dlemoal@kernel.org>
Subject: Re: [PATCH v3] block: prevent merging of zone management commands
Message-Id: <179799717413.12187.11183540535182404995.b4-ty@b4>
Date: Tue, 22 Dec 2026 20:39:34 -0700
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

On Wed, 23 Dec 2026 08:20:05 +0900, Damien Le Moal wrote:
> Lingchen reported a problem with zone management commands (e.g.
> REQ_OP_ZONE_OPEN) getting merged because these commands are not excluded
> from merging by rq_mergeable() and the BIOs for these commands are not
> flagged with REQ_NOMERGE.
> 
> Prevent this by refactoring rq_mergeable(). Simplify the function to
> return true only for operations that we can merge, unless the commands
> are flagged with REQ_NOMERGE_FLAGS or RQF_NOMERGE_FLAGS. This change
> includes all the exclusion cases in the previous version (e.g. passthrough
> commands). Operations that can be merged are checked using the new helper
> op_is_mergeable(). The use of this helper is also added to bio_mergeable()
> so that we can catch earlier in the code that a BIO is not mergeable,
> before attempting to merge it with a request. The definition of
> bio_mergeable() is moved from block/blk-mq-sched.h into block/blk.h to
> be together with rq_mergeable().
> 
> [...]

Applied to block-7.5, thanks!

[1/1] block: prevent merging of zone management commands
      commit: 0873a3344f879a9b618fe19504a40343557ee94a

Best regards,
-- 
Jens Axboe



