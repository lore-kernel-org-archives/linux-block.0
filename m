Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798317982;
	b=xzde2lV7M1CIXbu9+5fr7bhXjvEygTkPG0aIkAMtVKEJMHVl6R9HxXIMqvMvOwg4cCJK
	 qtPdR/ShcjafeD1GHK50So39pA7OyO0wE6Yboci0jfJsy/JHwduJMVzXNTDA4BxmLIyE5
	 j68USMQjZpuavmARvsnvYHArb8ME0SFFitjCwWpfhkfKv03/qnESCw2zalx0CZVGIravM
	 SH39djyoHtucZCLoelfZR2OEtoo4FSaoUhUuDgSekZOO9ewMDv17oHrzJlVvzPkzEo7aF
	 OCDnqcV0EjDnOoz7c/ZmsnY/y0q+I36Po7uPaEvqT2hpqyyrxqNtFQzh3izlGUHSZGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798317982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+igJ6PJl2yQ10zfds/npsiqUz+HSvRn3yamHHR8yHzw=;
	b=EKVPNroGtui0kRUxyoDK7U1IRhWbcFi+MIdc3Ea1cI1x8xH3ugGh0/oxu/LrzZMr9JZM
	 q1iUvQoyNbhjOk6srU+fS5QHuwLWpYdSYRuSwnX7Kq8+o6zr6Dxxaw+m89/fR1WTFs5xC
	 M/JSmrDX0Cci6Cnq2mtxLT4YGk3KsTMFlmih5AOHdpchS5NQp+76k04Yw2Y4HSyOWxplX
	 6IiT97DSmHoumCEVeBnWiziyQAfU3wp8kcmcgxlDuYg6lrEjWf22kLlXaoCKNiGvpn5CZ
	 WyV7BLDvpbvrCzjsLnTIFIdQS5cESd+ch4qYs+ug1xUjLY35VyCAVPjqBZ3vhwQd3BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dR4PiF/2";
	arc=none smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F4E5606A31F
	for <linux-block@vger.kernel.org>; Sat, 26 Dec 2026 20:46:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F4E5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dR4PiF/2
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-6820cdfc952so3798314d50.0
        for <linux-block@vger.kernel.org>; Sat, 26 Dec 2026 12:46:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798317981; x=1798922781; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+igJ6PJl2yQ10zfds/npsiqUz+HSvRn3yamHHR8yHzw=;
        b=dR4PiF/2U9f8DsJxFi+bVEfBQaMPFgIQAHgRdHxlOgxMUCv0zNDZ1mFZPSictIwRzg
         HGZ7tIqtwHNlbP2hAsoitZGjwjgvCK4p4lShb5u0kFUj6iDfBpTPFg6+1bN6B2pUfXX1
         aAur8cAycgmh55hqz7NC1MQdgRggygZSe6j3NeMEGVgr38Hm3A9Y+FB87OxxkjpJkEjb
         Dml5YPlajQZcZkC7q5BnUKBSdPPRHK3bs+sh+wrn85gW/aH/deRwsU9BFIg3ioHLZY6L
         THHzgFwb0ClmbkDlJmlP4reAJvOohMoH0MqGzAEGYy+gw28Fm2qDzlgrHuvpwuoWl130
         8e1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798317981; x=1798922781;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+igJ6PJl2yQ10zfds/npsiqUz+HSvRn3yamHHR8yHzw=;
        b=IlnLjSetG36kjTJ22Bxs4kPJXdFhbYpTwc0sQowZX1+JDCa4Ws8h4nKS19d3q1QNEL
         y6yPnTLUnWo+A19ZO46hmZWfG6mfDX7cYyxT1wEoAOKyc4iT0JHcbNJy5Y9oH39knShR
         scVWY9RFc6xYbHHyWW8Raaud+QVXESZBQP6+3o8Gce2fsBQRCq/wL4taDVxUtO4o9L0g
         ESTSR79pW15N7Yxft+Sv+aE+OSBD40uzLYIs6cW85Nov+G2iVzQ2pyPfQ8qrcmqAupJ3
         O5P2kvTd+jD/p4sEzWNa1DlNEz1ftppwyqpXNwjPCi9P6qM5kj8Uhhj9g+O9KokkDXZO
         FWRg==
X-Gm-Message-State: AB4q+uH7DTUyHwUUlsQAIMy82IHj3L1QIfpW3e3i+A0wySAQSFV/8Tmu
	ixGZv3guZmPswS2HJwvdhZp5XtViF1KffyOMqZvQDl+Dyet1Y81SkThq
X-Gm-Gg: AZFdTZfEDH+2YF2OsdEIr9fl5PzEzLWSw8YgrCMlYOlBymDgMxW05d/wE2XJetFSFOo
	Gvipcnf39BtFwDzVskFdTNDsGs4QNMc6T1ydqCcFEcN+mkiKrH6CnDT/bZUxXkb8ekxplvs9rNN
	sIHxD+NZ4qXfDPKkHSKMDWj49vzB6S37scoWHQeKeKnuJasJgsbiM7R0BmIZNxB4iqOdf5VerYP
	0L32nfoq+Km9NFrqN6254w251GFRUe6SA+aOqqssew4rBIp0J5Yl6RZEk0PRwGKhzcYrXPeLPS+
	YO72j1CIvLyIc2Ac1DSlIDOxa+WizztY9WHuW+ZuWqr3FDBzQQgzGTZeG2oT3oAT+y4FAC00cBq
	9PKcfddWtsZUhvx0y9yRJPXtJBtJKjEqrKmmtMxDC6LbMjtAiHFaF9qK3pt1ox3vI0Jp2fLIOVs
	Jl9s3rIYrBH0DL5RaIbqCfAWDynCWj2nXGknJwTjs/iO4ttIoP3e19x5P5oYv8/HPXaF2WYdzO0
	+ZzyuxiO6W/axvk3w+89jTQXIKb42T7s71izs7lFVaELC9RB8TAERECTu7YvqmcYBsjXCnbetYV
	y1C9bmspwqCb+YUmRlPQzuzhlRWOQf+ygfZyVFNqZa29
X-Received: by 2002:a05:690e:4501:10b0:682:1ba2:fbfe with SMTP id 956f58d0204a3-6821ba30433mr2598910d50.28.1798317981490;
        Sat, 26 Dec 2026 12:46:21 -0800 (PST)
Received: from beelink ([187.13.208.246])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94be5desm10046712d50.10.2026.12.26.12.46.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:46:21 -0800 (PST)
From: Aldo Ariel Panzardo <qwe.aldo@gmail.com>
To: Justin Sanders <justin@coraid.com>,
	Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] aoe: two fixes for memory corruption
Date: Sat, 26 Dec 2026 17:46:07 -0300
Message-ID: <20261226204609.1336984-1-qwe.aldo@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Two independent fixes for the aoe driver, both found by testing against
a user space AoE target in QEMU on top of a79543c10b20.

Patch 1 restores the locking of the frame list teardown in
aoedev_downdev(), which races with the receive path since the function
was moved to a work item.

Patch 2 bounds the number of page fragments that a write frame can
need, which overflows the skb fragment array when the MTU is 9252
bytes or more.

The reproducers are not included; I can send them to the maintainers
on request. Test details and what was not tested are below the --- line
of each patch.

Aldo Ariel Panzardo (2):
  aoe: hold d->lock while aoedev_downdev() tears down the frame lists
  aoe: limit data frames to MAX_SKB_FRAGS sectors

 drivers/block/aoe/aoecmd.c | 3 +++
 drivers/block/aoe/aoedev.c | 2 +-
 2 files changed, 4 insertions(+), 1 deletion(-)

-- 
2.53.0

