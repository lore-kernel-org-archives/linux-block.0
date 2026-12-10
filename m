Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914552;
	b=u10LobITe9jlC7lv+oz+9VpCZmXFz+bacL4yj6uGJRPHCjae5KP6Db+KEshcuAqYKYe2
	 dddkCGIsrEN0iG2atGDjv9GVKJ5hvJRqnjDK/PU77KQQ/xbeXH+Ec2JAHxA2mZwyhItyD
	 C9UJ7ZALOXK4YBLsedXADHPgN5x6L2jEjvuL4JEU2JfwiWv5In7ugmaWXV2hOonZ+JZxl
	 Q3NuNQITjJnNAkVZoAjZLTRhb18riJ9hLB77dnGkCASLlryEc3htZkq6PzsIstOpij0Op
	 +7zZ84nPnDggoSTZ53/up2FsiGfd7StlIPYx04MSOdB8gE1dYVMc8/mqFLiI4grQAqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=vrCxVtD0eXcqkligAUaV1EDZ9WYq6w8TXxWc/QFbwqg=;
	b=NqlkKCmoO8TbutwNWcGDknw+kCf9AFW+LXqpFzmNqoEPyOOnYYM76np7r/34J6pZ6BxE
	 qw9JwkLQgHwoSr8VOo4eN+2Pg5oBXmOnA7X+GI2BXS4/gVVLD3Vr9zHAFOBGRl/sLGoKL
	 qqYFmlxPLtZkm4CV82LV8BPd1zTH9XJbg7HXLugfBhW5hPQ2xIIt7nC+JxM9t4cXGdIPy
	 90JkwbfSDluLLmvgmQdChu7MkkfzuWl4BracFPl2iVzenDLDR0jmQR36irS0XsvcsALi8
	 CPXf8vWA1qchgo7c9hlm6VDOG9S6icmnRLkq8MKIe6TV46x958y3NFm1DHnjyg+P32w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=pKtCCffW;
	arc=none smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFA13606A325
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 14:55:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFA13606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=pKtCCffW
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b0082525edso6936501fa.1
        for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 06:55:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796914550; x=1797519350; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vrCxVtD0eXcqkligAUaV1EDZ9WYq6w8TXxWc/QFbwqg=;
        b=pKtCCffWRc0mjOETb1q2EqL24/pPd9nrqvSWffwzF+eRsq7FaNAzF/aoDze1AVHWVh
         BFBHvknLaEMcmkZIFYgaBkMTxFyRUSNAbU6gQlqRDMmJ9gG4VOUgh77ZC/qKU9shF9Xi
         pqgWCJY1WGNRy6U9BUvwVQwrSVjltbDlm76BrV/QfT/O4k6RG1KzLqOQOFcWAns8rjo8
         O5XOlbvChsPUffH8ie5pbeV4Evqerebe5Pt+ZCjWBgXutqsZlAOHmgwzx7FF0qgeUOH3
         7rrl/LKbfZj4/ygqGfRzZZrfnBWK0q9BbgDdNeeBVuA3lCYYSB3mPegi/vcHGA5i0hv8
         KeAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914550; x=1797519350;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vrCxVtD0eXcqkligAUaV1EDZ9WYq6w8TXxWc/QFbwqg=;
        b=T8uadBve3kea9K/L4tNrelBtiGhCpCMXm84xVd8bhjzdGyjaJ0ulkF4QCj64bLfEz4
         58kw31c+RY1J3QTrLKjux70qvwP+CBak1d2ypfO/NeDkNM7i3+72TEOQMLEYGdPyDq9q
         2SCUxrJZlQiNBuC9jajib/Fd/3fn3c3rwIUZonCnyroo2sPvIWr0w5U2MKTEaN1NCg0K
         cYgc7pP+eNsztllqF4nh6dIgOzGeHC6qbYZ4w1Ee0HJaWjTmYM5Qff/JoC8fYathebsb
         jMHubxtNkVFP99D0LlrhfZ5e0dA/AWiRfDmyiJXUlDScxbmtbuEnyh7T/2rXgu+nPVF2
         2dtA==
X-Forwarded-Encrypted: i=1; AL+hErFk+NWJpoIXe/7x7PYtyaABY8lvU+l8lNs4XzkImnOSPgO2F4ZTvmwnR6iG+7oOBk/pJsGBPJOxrkKFHQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEg7hkQOZwMcr5WpJpzK46pqvuxdm4nTuPvhrPeZMRNWQmd07TD
	Qa71JKlgTLM+ACHEdHUQpgriJo9syZN+xfGC+CRSmlpud1Zv8yUfaBjCjpZLfBNsOBTm8u+z5Mk
	fIlEAWGI=
X-Gm-Gg: AZFdTZcEo8VgcpN1d6PcSvOO3rI5o96j0MG169LIU8YA+DQ/FQIN6u3t3qB5bu/eoSX
	xAcAVOuHWh5IfsVrB6i+ZlL6isHhgl6qCc51WUTQUmXDFwdNoNqdAPIFrtD6sftuhH/Mt+KA3uv
	2rP/3ml7mo5cENYq0u1oiG2vOHfKNfkUCnYoFpFmGfWpqE0IkMNm9VBz2poaolvBDuBKyhpn0Er
	CuDj28GyHFGw4oBsBf3SHkRjIIPxc12MmWMXoYIBHNCXlUUFTbvsLOWyjpwzueTOtVOwZcoVUxa
	jXn5w6ZhbUanP+YkG3MsIkANuAY9tQUQsj7fi2sGib3jxu0jSPGV67Ksjt+oH+emZ7Wci1KyrXt
	bCsNm1Trr/UMVHSr9OlhhEOUz3JMWKLbx6n9tar/3aXW+u+rNjhUXerg1jrYUIAvmdEQBYLsGU7
	tROrC4eBrO+mLVUm5pxVhezfynw24H58TN2RbBgLMRZ2xz5Dl9jIfExkkRTl10hnS6xvaBi1HMp
	kRsWbpmBHBDRzxUPQv5YxJNwoMTQC5/rHnGmAxkyOiWPtKPrtK3tU/3im62IlPzNopzwI3Bql+m
	9EyHlPOfVg1Y2Oge1zOxbp2WdAVvkfCjdnC/I0ePH+SGm9LPo6WJ4QsiSQYEbcWWJcadPxvb
X-Received: by 2002:a05:600c:c093:b0:4bb:a5e1:8288 with SMTP id 5b1f17b1804b1-4bc0ed27e28mr91594105e9.6.1796914539190;
        Thu, 10 Dec 2026 06:55:39 -0800 (PST)
Received: from localhost (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4e5613sm90010555e9.15.2026.12.10.06.55.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:55:38 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 15:55:37 +0100
Message-Id: <DNH51IMQLSGN.2ZB4YGBTUTCQN@linbit.com>
Subject: Re: [PATCH v1] drbd: fix use-after-frees of disk_conf and rs_plan_s
 in chg-disk-opts
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?=
 <christoph.boehmwalder@linbit.com>
To: "Binbin Deng" <18983559317@163.com>, <philipp.reisner@linbit.com>,
 <lars.ellenberg@linbit.com>, <christoph.boehmwalder@linbit.com>,
 <axboe@kernel.dk>
Cc: <drbd-dev@lists.linux.dev>, <linux-block@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20260922150104.156635-1-18983559317@163.com>
In-Reply-To: <20260922150104.156635-1-18983559317@163.com>

Sorry for the late reply, but looks good.

Reviewed-by: Christoph B=C3=B6hmwalder <christoph.boehmwalder@linbit.com>

Thanks,
Christoph
