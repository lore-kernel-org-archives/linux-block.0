Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798541974;
	b=pcNBQPwr516RjTNkCwv17KWJSQMDvKEa9Qh8S6ZXKVVMqT6bpqecRRGhZ6WQY7/SLOcD
	 GNNGxjTQCrRtf5fsAArwqXghRzE5uFGv+WYHxOLjYkUPXw+TWb74wiJ62oTMZvD7l35IT
	 ahrGTdzX3fSgV1Qll238i2VooA3Zkl3aakiu6T/+XwmtlStgO2o8YakIOrr5Tzlc6s/O4
	 AW/dxD8PmZE1RS6QqGZ2W1thyAT+ViRMDmWagXgBZh9+PbmJ9KA+g8yZMD68ajUk5k41w
	 Kv6vagMtxm7lqO8XznNBdi8Gus0M1D/VHx9AEWaEBpVBYofkJuOLQV/5XiwKP/HwEuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798541974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=iGtSU1+qKTZgk0vstDuHozIJxs+jnPUfldi5d8NWZnU=;
	b=yp9y3lWJe7BL8zTEu5K6k8e92Ik7EF+zDIuQ/07G+/k16ZLK+VF9NLghDYTuGz6hecV1
	 P9iFwMNYNZJffemeM3V4UJzKE2FTTj/vHz1pLWPTAlDsYYGyBp8YVkqCKVpwK/bcqx6RJ
	 /qaoXdmWxoB8ehpvmGihwnbg5EMi89bC42ptmHb2K1s1dyRpKKSkQubL6a9GBPEHCZByU
	 Jk+KrUZAhCPkcB9Kfk29UQJMnLwCOC1Fl6ziQlVo7IVJs+DWQ+UdM2Xvwx9YFSK1fakET
	 pJp4i5XZ5OMPL7bVcgkeFo75inePkS/xOiX6+OA9hH5DBr3OwrhNu51312lfpfkhkgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Irl2E3oM;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEF00606A335
	for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 10:59:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEF00606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Irl2E3oM
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so55778005e9.2
        for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 02:59:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798541972; x=1799146772; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iGtSU1+qKTZgk0vstDuHozIJxs+jnPUfldi5d8NWZnU=;
        b=Irl2E3oMkIrwRT3U7Pk2ebCJxqHxmthu14b8sWgU1DDcjQg1hiebJA75XMJ71MYa20
         p9vQKyl9nWTklCAjWV3wTmu8kOSfqCOkkv7QldogYIHiD2P4QfkLypSqT/ZMcNFs3jxQ
         R77268LG28vYLG7v4rdGrVCSlcs5tF5BZEwtbyXQHtMnTBQGw7bYXzb8V2HiHj28dkxd
         PWLqX1bErIzPduHY63cY20ZWyJBTnT/LpnN4tE+Bov5hAR53lUyAFKaHnjBPwYMNfvOC
         X2quc5YXZhFN18Hf1mhA24Y+JRmMUYOpylNa376dWol2tNXBeivBwSJTOgaTqnW+pF3g
         wUWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798541972; x=1799146772;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iGtSU1+qKTZgk0vstDuHozIJxs+jnPUfldi5d8NWZnU=;
        b=xBz4FwIOz47XWWyvf2LTLNhOLNxGJEf5e3dPeGpNuOfu6NRMRikaPJS818vM8+vm/E
         RN/CmeZWltg7P77wvoyuwV12eZ09mKgErYxQYSDaLUViTFdT1H44Mwud+mPhGMr6Rvwb
         Y16tT4oD4BbSjUxDI4AszIQmZ00GhC+dRjXbZwm8hFNVumAs3jae/SxINlWdsaSTIweG
         aTQfnQ7RoUKeeZRFNEGGYDHpVi3MVY/rS8dqKMQHzaqgEgg6FjLNgUi1fXOtSwdZ7KAF
         caWxn02gykljQ2LfIYLFISYRlF23vPVfF1xZPq6z97OTl4E+TmOU2UYE4B7l0IG/475G
         cdEw==
X-Forwarded-Encrypted: i=1; AL+hErG/1EXCwvS/CXcN1DBaXgSOQQLdQ09b1NV9q6vQbrPcRJDRk6RFq/0YCTgTNR6hD1sn9xO/bKxb0ME9tg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGs9craILHESM2d9m/QoVq49j0mVCmJedRDoi5DlAL7qZ5xWavq
	gUc6XqoD6K+s7A1BGDRPgAMF5Aa7WOjaC31ouW1k4WcLcD1D3AKyuZ0KoMs5CsfIEdo=
X-Gm-Gg: AZFdTZdySJIxyO8LoYFRXSCbgHoFTqBjCMHqKNMLHc7aVsQpz52Isfm8zHzi5GaDi+c
	WOQfCAoVmfv7slYf99GMTaU/0LvvFmpeIiM5AhdyzRAxrud7SztrOMr4DQdNTrH99qfQ0+j9Wvm
	m9viuEtF+A3EsbpdwWtg4FKQzrdawCzBMmnAEqETiSGzV49Mxp95VpLhDlcEUz79giKF3+SURng
	9EOefb0dDmmY33AsNpTx6ytgOL1v7WVCnTKNjkSjdZakguUxY8l7gn+3VwbmQ3i2lXCXWx64Yzk
	erp3Hm9e+kOF4UGmuR0/7FzEe722oQleaDj4bAwiyREASRSWcWGDxMIbXMnmNUkDjSvjSrkbP/D
	naaZ6ny5YNQj69Tfs+c0VNev6Na6y4LuYntfB21FFJO8osfEHX0OCvFrOEDo6jnf/n94JoaQwn1
	n6nBjnB7KfypeEBha7eK+wXYG956YGhNm1DypbEu1ML04vMfnI0ZgdGihRbkWDd69smkHA3PMIk
	fC0hT5gQDQMKpLnlSd+1F1Gilg4L+RzU6d9tXnbcjBxXTN4chadk5kjymeBju90J0ErNizM+2k/
	RbGl3uZz06j2RMk1qTmISbVG3nPb2aWdaykNfSq2926DeIjpbBTA9WjMGJperCKTJvEHfbqhpDm
	XEqfokRbaAYXmQ7QSiA8pvhlC+O+5GrKxQ4qDUeF5ucMzquc2m0/VmGd6CYhjfYUY6T41y2A4gO
	BT+n6D
X-Received: by 2002:a05:600d:82c5:b0:4bd:d328:8371 with SMTP id 5b1f17b1804b1-4bdd328864fmr317343605e9.9.1798541972183;
        Tue, 29 Dec 2026 02:59:32 -0800 (PST)
Received: from ?IPV6:2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c? ([2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm53322705a91.10.2026.12.29.02.59.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 02:59:31 -0800 (PST)
Message-ID: <43c55ec6-3773-4316-a4fd-3b3bf95ec4f1@clyso.com>
Date: Tue, 29 Dec 2026 11:59:20 +0100
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 0/3] rbd: add "full-force" unmap option
To: Daolong Zhang <dlzhangak@isoftstone.com>,
 Alex Markuze <amarkuze@redhat.com>, Ilya Dryomov <idryomov@gmail.com>,
 Jens Axboe <axboe@kernel.dk>
Cc: Dongsheng Yang <dongsheng.yang@linux.dev>,
 Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org,
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
References: <1798419706.6B31B4FA.000.4jyJ2L1kvPzf7R@fangwg01>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <1798419706.6B31B4FA.000.4jyJ2L1kvPzf7R@fangwg01>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Daolong,

Thanks for v5. I applied it to current testing (a4e6d643554f) and ran my v3
and v4 tests again, plus a few new ones, on a KASAN + lockdep kernel. All the
problems I reported for v4 are fixed, and I found no new ones.

Patch 2 has a small conflict with commit 75dbb685f4e8 ("libceph: fix
potential use-after-free on linger ping and resends") in linger_ping_cb() and
send_linger_ping(). I kept lreq->ping_sent from testing and put your abort_err
check in send_linger_ping() before it is set.

For the series:

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
Xiubo
