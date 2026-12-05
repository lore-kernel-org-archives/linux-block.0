Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796481235;
	b=pU239ekDQY09KGbjwcB0k4D/ZmQfrWfxQruTTIyEQMjKeq8gOULrXcYdwFWOq1+bBkxv
	 5Qvbq31WEVD4RjixjDyx5exD8sHpX8Fef1XuRlFj4WtRANMr4fyny3oRxU13u2UnLLdGl
	 SZ9FtTnG77jb+Djt0GVMmtrglqCYVK139D/CytDAp+pBUbNi7jF7Y6Ory9X+lIMq2oVKo
	 kpP1CUKCVysD6bcu2A4JpSi+hXJ3WUmZkkAZf5ZAmtaNHFejdCDo4akZgkJ05rYqVOJUm
	 9azeovdBYh+tKqWcQtPGDDbnY3sDrpkzcbkscfTWXxCorZ27o3pVXZbr30vM27G0XRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796481235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=wycuq+WNLQEInZ/KFhPzTup6pIfCQLDPifW8ILAIY7c=;
	b=U1/LIrhYRBHnaLnKNW09Zwko5WiMwB9LGogsWX0dSN9PWO3LQbBjf5Bub9sS2xa3H+FL
	 +7HpXx2lGV6Q1leIcjLlroE6HpKYGI6A9hYdJWBaXrGGQyiLymcTo8g7rYVpLfNuawmsy
	 OGTcHrBpNJ5ls0ewD6MkeCaAm8znAFDJHQIp/TEFxEHmVrluc82/GCeNujgIXs6pXyQUP
	 o0tNBvDYlJ1/9ovE2qNt2PBTKteJHxbcqbJbtpwWno+ZtltPPidn1bS9ZJd1JLgLDXvKw
	 KmWB7bDamauHFHwlcnbAqC4mniU+quQWJo3SvW2l+AU7zSYvn+T84zQGXmqOkGAVGdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tYFZXpGn;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79ADF606A32F
	for <linux-block@vger.kernel.org>; Sat,  5 Dec 2026 14:33:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79ADF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tYFZXpGn
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38431138772so2683098eec.1
        for <linux-block@vger.kernel.org>; Sat, 05 Dec 2026 06:33:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796481233; x=1797086033; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wycuq+WNLQEInZ/KFhPzTup6pIfCQLDPifW8ILAIY7c=;
        b=tYFZXpGnCFjQyJzg9QPjJKzi5nkyEAMgcrLxvDkZ8NM3x7lU6JgHNkMgG31Uva2He8
         Rm3DIq0il9QT4JnLthRWDDdXR13QIEQigizd39bp0qtPOJmj6RfF3egO1WZqjE9ltUYa
         ok+yDOrKlUBhxUtFSutl+QLxUZafKhwtZQ8vXPPK6rrhfhQPICx039pQJ6xdIX+tOyEH
         KEQm8hJlYfdN4CRNy9UW+oiTBXHg+KkUnVkChDjRCnqoZ3EPld0UfZV+rEhCSWMsIpAe
         o9Vx8ek+Mv8VU/f/QpSU3EpzKj1QoVreUM1pCde6MkxhNKaxmbFdVIcc8B4teJGk2I9r
         VQgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796481233; x=1797086033;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wycuq+WNLQEInZ/KFhPzTup6pIfCQLDPifW8ILAIY7c=;
        b=lVq4AdEsvF3gp18eqmYKY72CswMcPPRqQcYiAMDz4jabmNVpdOSKhIMdhHTLFEgt2q
         LmHCLmokCprHQbxvsVSafMOrZOZhVl2tgTlMHdCjJkRIj1owI2HIoMt+xy2N3D+E/Qr3
         t1Wq/0pOc8da6I29spNFyB57D6fdvCNIfehZgrEdr/16gatPA8yuf7ZOoQtQfc5ScV0I
         xL4OWu5XulorGgxRQWV6BOlWfXz+H8tb2MTYfGLsn/VIU675KTM+JLJwhqNeK9llVKom
         cTLM7lVt8dDMHiM1YMGpt74enrUpBUeoVzIrnLtfnSM+IGxblDM0GfGYn9QP6fbaPu35
         FTiw==
X-Gm-Message-State: AB4q+uFZ/RhSxUqipyH1lYb9sxLTjyqB0kSKJ0N6PQ26u2yB+hx3FGqh
	7zXr0mN2INtgAkykhJ7+Z4Sxe1MqEam4Jhj1+gJcPZOSNErXcrpg7y73lUf2+sRAnbw=
X-Gm-Gg: AZFdTZcdupvkCJ2mtpOGGDNGQ5QKRcFH8zrYzG65Gsz/KoKiMobOSnaOGaZvVbpRftj
	OgNldUBHOZdPJWPueIkSg2PWtxkohK3qKK5e+HPx1jFF+c2+P+Jd1+4gWqtH3mCNRyFmFAvtwFR
	ccAxwuoUe75OujzJkNOAbVg7JkaJEBaHvYa7tUvh0QQFt+Bzp8G9bNBqLKAvZoc0tvnGBFeigsv
	uXpwPlQeWSFkVhL/pDmzGSEGDr0lxhDaZWTqyxZ9uDlZWruqOcCb/zzI69sohSNRyY6nK1tN9Ux
	++6wYA7R+yc8UOKwLWXFhXzXRR13l19TFTnZAOaDtTlQVUgK/hL/LnW5SB6WpVnwWddb+lN7SHf
	jEhBGje1gTr+60Q9fQQ1BKBUTvRwRS73TTBzNbJsL6yzpddVErB7c7UOiuYq8CFNebW8P7Ro6yF
	kaflNbOVsiUrvi8Pb/YrLvxXmt7wtrZ4aV1kD/cwgH9qv+3dFlGEJXh2MF9vEolMWxpsS0hxq1G
	NlXo3KJoctAA8UVlQae9Mb91pwAQOWCnHBTt5oEOYUM2U3tMp9nz5KZsIVNUykHMHshNFY53yn1
	9e1qW8C4KXBnTylacR+TnVh7D8SGA0ZWXBY6B2YjorK4m29BrnqtH4UixNllchm9qAz9AW2DBUk
	HrVdWUM4il5TtBjWfJA2KEI4VZ2XMKUMpMuNIeNojUcKt8JwU
X-Received: by 2002:a05:7301:6405:b0:387:58bf:9f57 with SMTP id 5a478bee46e88-38758bfa222mr4168019eec.17.1796481233514;
        Sat, 05 Dec 2026 06:33:53 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm19616460eec.15.2026.12.05.06.33.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:33:53 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: linux-block@vger.kernel.org, Md Haris Iqbal <haris.iqbal@linux.dev>
Cc: linux-kernel@vger.kernel.org, Christoph Hellwig <hch@lst.de>, 
 Jonathan Corbet <corbet@lwn.net>, linux-doc@vger.kernel.org
In-Reply-To: <20261205141912.37608-1-haris.iqbal@linux.dev>
References: <20261205141912.37608-1-haris.iqbal@linux.dev>
Subject: Re: [PATCH for-rc 0/3] block: error injection delay fixes
Message-Id: <179648123285.22506.7832315391234199419.b4-ty@b4>
Date: Sat, 05 Dec 2026 07:33:52 -0700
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


On Sat, 05 Dec 2026 15:19:09 +0100, Md Haris Iqbal wrote:
> Please consider these for the current rc.  They fix the error injection
> delay_us option added in 6bd856cc9996 ("block: allow error injection
> rules to delay bios").
> 
> 1: fail a delayed bio if its disk was removed; unbinding sd while a bio
>    is delayed oopses without it.
> 2: clear BIO_ERROR_INJECTED in bio_set_dev(), so it only covers the
>    device the bio was delayed on.
> 3: copy the flag to bio_split() splits, so raid10's discard split isn't
>    checked twice.
> 
> [...]

Applied, thanks!

[1/3] block: fail a delayed bio if its disk was removed
      (no commit info)
[2/3] block: clear BIO_ERROR_INJECTED when a bio changes device
      (no commit info)
[3/3] block: copy BIO_ERROR_INJECTED to the split in bio_split()
      (no commit info)

Best regards,
-- 
Jens Axboe



