Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786532;
	b=UMei+aj4C3ARP01P6YxbfMHn9ijqHg1vN1DbO+76c38vJjMY0zkee1drQcI/wjKXGy5p
	 fLolLMVcZ+Jzi+DmzKuEO6EEVwHTq7BkeghBMXikBdaW1WAcVe22Udr1uBs/YxDL+dTk1
	 xCKwjICUCKm8AYYKCrP5kteExA4uwhCy/DEKPjNCQIWK3qsfnzHSAvEL6baoE3NqCWk2f
	 N8gRFQPlFfG4zyqYVxkeVp/s8vJhcqgawUbI22MicXgFe7b7QiK8W4RwwkFSTRFs982ly
	 dULzrKTc8zxENzzGVjtuZf6Pt8RCXDa9dAMop5M9pmSRoJm/5y3SQQ9ijhJ6BenedkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=tTaM4tNYp/DVUAbwYD9UNcpOI5fUz7I92z8kEHTupls=;
	b=Rwtmr/U/X8hV1dl9UCR98Q2BojYXvMiNJOTYk07JmIIp1PMHLTGfMWDFdKa2PDLpxp2L
	 Q3eeIzpdccFRFmsL5GfiYeCa1MwBRmV0bG/o5bv5RHBhj+YPViw843ocg1U7/CD14B9EA
	 5NsdSawcEWxeKZBXs34ng+mxByacjNf8zyuplhurJlUirij3l+7DJxVScy4k3ANgRAKq2
	 WezQbK8cyUWIg4tf2rrHr7oAirzPEc853O2HJDttoG1dPvwXsiMeUJtMUOPqeBpROE8DR
	 JxbAl+h99QkOMWk3/f4cI1oCpKg5nP//y63mKvSEjDezYV/8Hi3yYAgxq4UZsRbaRlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=wcQlvuuI;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DF53606A68B
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 03:22:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DF53606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=wcQlvuuI
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38692f62b22so976033eec.0
        for <linux-block@vger.kernel.org>; Tue, 08 Dec 2026 19:22:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796786531; x=1797391331; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tTaM4tNYp/DVUAbwYD9UNcpOI5fUz7I92z8kEHTupls=;
        b=wcQlvuuIhLFeYh/BVCzFF54fL2XkEomWeTYoaiqPY3IK/78c1zhgtxVPAeExZi+++X
         WjrO+WfBcqJ2bPqpsTOFwqW1P+7szxnlEIEU2GIQUMOFdvE2/QcnHWLvguoixupKFaVm
         oxyl/U//rL2nyFzSRsLDaNwJ+0zNRJzPYv6Ln0GmpSQnzr+HrnuHqbQfhdgVyT05Jpxp
         Xvedr4RU7PYiIdDePBOtR2gR6pGuJ+npVJLbMul5Zb91PhBJcEzPMRBGV5e5ExtKrDlV
         qUmLof4tok3KBOYWTffRDdM4Y8sSbUhNb28kBgz0/IPWfEzwKHOI5e2aFwxGLwwyjiTY
         /Zmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796786531; x=1797391331;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tTaM4tNYp/DVUAbwYD9UNcpOI5fUz7I92z8kEHTupls=;
        b=O4ZV06ZQcu+zRTVAEYo8NOvgteHZ4NScsdVMmKUgGTKJhkOmDgF3s8PinpXweJlD4S
         VGHFlEGAaMSuPuVak+xNdeTSIxPvV/CLbXgP18CmC+KFZ3bgWwag/n0XsyFxa8uHpJtM
         OMji5/f0ApbdGmcmBR76xGhDnq7jQrte80iiD8SLouzGl63QQzK5t9QuEwmtYjcmoEiw
         mxI24avh3wzVda2Pd3CI8Q0qI1ytew5QIA8a8NB+g+s1gTBtFGIBhSAjafjeyAn8o8/E
         cAf3mnVzV8W/QNmFGHDncFCEWIsgN3A90n6MxbjbHuMRtlyF5ywZG3hYytKD43Yt/eVW
         4Qkg==
X-Gm-Message-State: AB4q+uGtWIEuiili/nzZfQmhIM7f3Rc48UiU8paI0fTEVxQgZVYPEhtG
	K3Fx1WZqyffMo4Ate5mKbtnI2lD+GGQ7sMJl3Xc998mSVG9mkvhDoSEF1mzZrYp5zRQ=
X-Gm-Gg: AZFdTZcy9WodUiajY0agAvnSC3QqOWExbEIUP7mmp71LILNZ/ngLd7DlhAVDEgs7ciF
	cQMtNCLyNsHpg0Xw25lVyIzLbla7gEOUUpcrx8LBGlqKkfzrVFrVV7tOixZOIZgQB6e0kk+XAVk
	rJNQhKcu7TMjRSStrbP+aAmomvR2eBtVRFnJSNtLP9kz6PU0p+SHT0elGV3X3ZOtw5YAX+cONKh
	6byy5+3uQssH8PUyEiizgwYR64dFWyleeQgVXYx6DpI3689GQkReYlnykekyoVj8DRZG/g6dVlr
	M91siw2yE9amg2499zeh+1nhGpVns0yUOQUlWpFdRmM2SQbRtrzcjLKIi5HJ7sxSfZtDfVFqzJv
	9u5nWv235+fSHfYn7OfgliwbsWs5mhTR2vHKcNp08NmqdPTebjJjnuDySxLB7kk3LhlbDxkYNGU
	VaxyF9UAsdMgNC2zLSJoG1aPgx4z2/MPGG9tlJvgyWFtiG8DsasGTVWu5cFBrk8qNzYU0KuUVdG
	Fzo86IzOqAfuMQB5n4vORkF4bOFmVzuvfh3L7g40NdkICghucGbF0JH6RGhSi/unc6N1l8Wc9vy
	uE9eOWwjv1f58D6tkJsNDn6vAzP9uvYn0barj/JMPkp+5mVZ9s0EnKP4JR/ga4KC5eBr7IxW5Ub
	JzfG1U7nBK1CpAZYliMmkds3vnx3uXjo9knUNi6VkwmR1h55O
X-Received: by 2002:a05:693c:4144:20b0:386:8d2:929b with SMTP id 5a478bee46e88-389bc541640mr1487444eec.23.1796786531446;
        Tue, 08 Dec 2026 19:22:11 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm6626247eec.3.2026.12.08.19.22.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:22:10 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: =?utf-8?q?J=C3=A1nos_Szathm=C3=A1ry?= <szathmary.janos89@gmail.com>
Cc: linux-block@vger.kernel.org, Ming Lei <ming.lei@redhat.com>, 
 Christoph Hellwig <hch@lst.de>, stable@vger.kernel.org
In-Reply-To: <20261126233710.42048-1-szathmary.janos89@gmail.com>
References: <20261126233710.42048-1-szathmary.janos89@gmail.com>
Subject: Re: [PATCH] loop: only write back the backing file when direct I/O
 is used
Message-Id: <179678653066.15559.4761012253743836383.b4-ty@b4>
Date: Tue, 08 Dec 2026 20:22:10 -0700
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.15.2


On Fri, 27 Nov 2026 00:37:10 +0100, János Szathmáry wrote:
> Commit 86947bdc2889 ("loop: move vfs_fsync() out of loop_update_dio()")
> moved the vfs_fsync() of the backing file out of loop_update_dio(), so
> that it no longer runs with the queue frozen.  In loop_configure() the
> call became unconditional: every loop device setup now writes back all
> dirty data of the backing file, also for a device that uses buffered
> I/O.
> 
> [...]

Applied, thanks!

[1/1] loop: only write back the backing file when direct I/O is used
      commit: 913543fd34d540e42c5c810fcbe1b4a5ec5af125

Best regards,
-- 
Jens Axboe



