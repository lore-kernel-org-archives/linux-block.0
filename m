Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797390390;
	b=WGGct8uVy2R6vIX9Xw+NXxKHoSo8yz3NriTLJZVqTNJmJcpbz8+c9OdCiIXGpg57WonP
	 bBDBI/foxvP+Li1MESdY1cUPWJ4SerSezSM+D7U1DOPWUi+ZdWfUf+8ARCjIVcvZtRkw5
	 lVUQqaOU83FB0bmu1EuHlg/bjGcZ4j/ycK4lQt4rFumqSVceMoih+0N1/JC4aa1+lfS+z
	 jYZTfK/9JzHMcOtRCJxYq1Q3Nc1VHEUOopU+bpd+8wgUtK+ga34fI9qzgSXW+vswP8Ap5
	 H2hnpANnACtVta1BPqcvtpDGQUPj5qH1KoLYOJCgQprQ6KnBBFpCtRFY8/LepBMHOXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390390;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=p55iKUz0jXdUAHBpPbGTBCovUQPa0CeykFLVyuBHtdY=;
	b=oQzDs7PIdtmmEYuEwOqD7LYVRE18fQnEzsj5DWhwV+YSoWr/ntlkShsCwgoVHmUCegmF
	 87oZ4bVfJZcgZ76lD44YguA/uSdioei2+Yp1cfmZ6SSkVDCirbBBT9WiM8LBZY2EoXHdi
	 9yggSDKJWiRe4f/aPsECi6nnZLH3l1lLo845c0iERX1cGcVDyfOjTyTe6H/2Se2EGsK6x
	 omLMcFcxuQwMmv5tV6c9tmQDTwytU2/Dj/AZIWmzYx7qzNbA1jKnG5f7nfAHd9mPtRCh/
	 fdpks+OnJKtvXdzm82PeWFcwM8NCuSU/TycY/vWbeYgP/B8trCyv0YSn3OgDAia/tjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=GEs6OkZ4;
	arc=none smtp.remote-ip=160.30.148.34
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52C97606A31D;
	Wed, 16 Dec 2026 03:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52C97606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=GEs6OkZ4
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jpzMl2JPkz5PkGj;
	Wed, 16 Dec 2026 11:06:27 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1797390387;
	bh=p55iKUz0jXdUAHBpPbGTBCovUQPa0CeykFLVyuBHtdY=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=GEs6OkZ4kf9JMV+VYBmi6cjByAH4QVINT8Bhi7DUaMzDLOUtfu7zMklQwxKK/rndK
	 SSctfX33aPmsdTjmyg9k262J6Ewekxar7kpspO1JiLug5cK2zSJ+vb6mjnWg+pHEzG
	 kfQuuKMSVwQipTCv4bxjHYpJPgq/5zWtazioapRJDkjpTHWoGNoSS5e11Y3/VROUtJ
	 /UP0U8L9cY9KVuk2UVm9dMjr8r/29sCQHUdxA5kaE0YKhAGxBZLBkle+4K1Jcqi7Od
	 VWYhWow29eItRmcsm5YyXMvwuPc44vvAi3w/EHWPqYkyb136pc52WjHkkkFnrmQELg
	 V9AUB0Ty1Vb1g==
Received: from xaxapp02.zte.com.cn ([10.88.97.241])
	by mse-fl2.zte.com.cn with SMTP id 6BG36H2R022725;
	Wed, 16 Dec 2026 11:06:17 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp01[null])
	by mapi (Zmail) with MAPI id mid32;
	Wed, 16 Dec 2026 11:06:18 +0800 (CST)
X-Zmail-TransId: 2af96b22002a1ae-de814
X-Mailer: Zmail v1.0
Message-ID: <20261216110618697p1u6jpEaG-dzxjNhYNY9I@zte.com.cn>
In-Reply-To: <42d03a12-1d75-44df-8a02-1e8554d819c6@acm.org>
References: 20261215184644721-Buy_p__uAu63yawS9PKP@zte.com.cn,42d03a12-1d75-44df-8a02-1e8554d819c6@acm.org
Date: Wed, 16 Dec 2026 11:06:18 +0800 (CST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <bvanassche@acm.org>
Cc: <axboe@kernel.dk>, <linux-block@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>
Subject: =?UTF-8?B?UmU6IFtQQVRDSF0gYmxvY2s6IHBhcnRpdGlvbnM6IGF2b2lkIG92ZXJmbG93IGluIHRoZSBlbmQtb2YtZGlzayBjaGVjaw==?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6BG36H2R022725
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Wed, 16 Dec 2026 11:06:27 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B220033.000/4jpzMl2JPkz5PkGj

On 12/15/26 10:09, Bart Van Assche wrote:
> Since this code is modified, how about caching the get_capacity(disk)
> result instead of calling get_capacity(disk) twice? Caching the
> get_capacity(disk) result will add protection for concurrent disk
> capacity changes.

Agreed, I'll send v2 with the cached get_capacity(disk) result.

Thanks,
Shao
