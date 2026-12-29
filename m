Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584241;
	b=fUHRlu3++PGMLQh7pmeSMTC+/shDFoRYN/YO6STCBhjB85QetnS/ZwWNWTMoV8HBmQ54
	 vI6bzF4y10jjzt25BKRpIuvbRR9o6ITmS2FHLJQ3tyVtMvH2fc4fCcKLEzsPc8PDukW8I
	 Ztp26QWjb6AWRlWyMPsUs6epxq+RogYVMqGbKnAf+GKcJKjNjuWW40LGEM/kctzewBIcF
	 nqrewfbMCMwYTUfMV6dMefTVdM7Vwv8o98NNkV0VBHSFkxRLyMFVKwy2PhD9uUywZK6pg
	 +296JCNduiTckJyO/uwuP9AK4quXsaj5XhfWVgZNoFmIIA7EbB0CuSGeDUYyEAZF94Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584241;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+0cGL/MIHc/l+fB7K/WuUxnEg+4KiWaG0pb377R0h00=;
	b=Mtro9y+hSEjJ6CzoZplYKGVPVJzmmnQ2IKS+1kuKBp2qKGb2wW0MS8mnqp1eFq/cZxQA
	 upuBHy+YD4PXiyFnAEKjzqJRP9ZwMqME0g7fMuxAjffEsbTg3n+LMLtR9p9EvMFLT7IDz
	 Sudwg5w2PTNf/LfaX94Ei1PNfi2RQZDorWC2k2i0f/bFQSUidjOzrWMeCCsQlhSReLMxO
	 iTS52C9Y6yqnsQQlkQZ4zOHtiqGj4c8jiJHjP5FE1F/h56+4RMOlLzBcnEL8uj34OmpqU
	 xpZfZ+MRXwSYLAbAJdFhO0VnCl3waX0y6BUzM4G//y1zoOxfqiNF45eAgiVxr0leNyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71442606A31F
	for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 22:44:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71442606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38d387cb0a3so2850318eec.1
        for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 14:44:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798584241; x=1799189041;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+0cGL/MIHc/l+fB7K/WuUxnEg+4KiWaG0pb377R0h00=;
        b=iKSSQm5Cs2huEqgNvl2FepI+TENDwVrqKq18PZVN8IHVCgSr9QLL8FqocfYah1yXqN
         KjH7kD5noVeDktRtLwRizTeM3ea8N04cGfKOy5ScwuhE7so7NnL3qQaIFUzhbPNMQ/46
         D6tu5PSL2RcLuAd9VarCCiIM7ZEYmHVceZK6S0A13vGLldbU2Cxcx66LTtrFDgtQNOSg
         U3P8Eu1i0WIZ0WQ183v3JmIKQR3oQKLtqj3brjEGqgdU97vT0/x9CyT3yV/Omm/O2hfn
         Zs7lKdR9fHq4ML+E0hfTGs7PHWgeMx0/I8hHUsD+Fj+wgpQ1Vmen66dMJ429jEAVqb80
         LvVQ==
X-Forwarded-Encrypted: i=1; AL+hErFVQ9YTLdzB59J2G/La+cJo2tDnvwmKeoT6MMrdxwS6uxt9lcN+6yN1Bc8sxxH9o9w+GHtcpmF4Z1IkDQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGcbJCy9LivUIWuhfdV6ciGxPIywXWDVRJ1dsPyVzx8D1ddDtbW
	r6t21GgJLMh8PZYH6jnclXxLmJ/nIaDv7IwF7kwUX4Eo9Px9BQ/BoiP8
X-Gm-Gg: AZFdTZeyf88wCfKjWcN87xq+MYDgyXHDs6ClyBRppnhzuXslsm71r3BdZwEq7lifQzw
	hT6s8wSDKF8Ups6YxJteJzkvWcZfv93h9/E3wl0yM/+lqVtTXQ55iZYNWTIO7SnZMxQk0M6bUgA
	s2W0M2Yvb00sXJjk2rPUWLgLngOl8+nvHe3L4IqUvzR++8BjfBccosgxAdUIg0ILReLw5A50UNG
	6vqK9d+tPk0KjcnXoIJm2bGU+JlVl3FuWkAIxDrsOB2zsM1u9aExkI2RW5HLC2K5RF3mfnHrLl3
	7AImro2/szd5spm7fPkuMslOQVYw2UPQpTBfkD6TPYi1FL+2cTeykp+VEF4SNONhiW+maYEbBHp
	/70HVc1SobPknsUtKaY63zb2ByqdDR5GHFXNModlgptnzgyISroUb8DYU3OSBZDPkhwzkkCB8mb
	yUBE1Ajz6AmVHWkjyLGeXXSM6SUo3kiaHrvkkAo3hl5hNIDSo6qMSmkFKAVJm7lX0FlnAior2Iu
	QqrrAT8cdWXQdpV1T61M9NmNk5RHce2c+mcvLn/crEPSwYNMdnoIK6skmG92cwrmwmsuYGVzXeZ
	ccdWpybRjgMN
X-Received: by 2002:a05:7300:5b83:b0:386:9ff1:7f7d with SMTP id 5a478bee46e88-38b278ae184mr38043198eec.4.1798584240463;
        Tue, 29 Dec 2026 14:44:00 -0800 (PST)
Received: from [127.0.0.1] ([187.15.101.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm66308785eec.28.2026.12.29.14.43.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:44:00 -0800 (PST)
Date: Tue, 29 Dec 2026 14:44:00 -0800 (PST)
From: Hoa X. Nguyen <nxhoa96@gmail.com>
To: axboe@kernel.dk
Cc: phil@philpotter.co.uk, jay@artiphishell.com, linux-block@vger.kernel.org
Subject: Re: [PATCH 1/1] cdrom: Validate MODE SENSE lengths in cdrom_mrw_set_lba_space()
In-Reply-To: <fc0049b9-1ec8-4856-82db-03629bc9850f@kernel.dk>
References: <20261229195717.1077-1-phil@philpotter.co.uk> <20261229195717.1077-2-phil@philpotter.co.uk> <fc0049b9-1ec8-4856-82db-03629bc9850f@kernel.dk>
Message-ID: <20261229224347.82738-1-nxhoa96@gmail.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Jens,

Sorry, the commit message seems to overreach. I can send a v2 with
just the bug and the fix if you'd prefer.

The same clamp is already in the kernel though: cdrom_get_disc_info()
bounds a device-supplied length against its buffer higher up in the
same file, and 3d676e458fe0 ("scsi: core: Validate MODE SENSE lengths
in scsi_cdl_enable()") landed in v7.3. This does the same thing.

Thanks,
Hoa

