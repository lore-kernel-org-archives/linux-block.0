Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479844;
	b=4FReUeoPe+w5lDuJHk0HWDcOS8Szytng3K+YU8h7XEKCPvqKUSTC9M6yur8SkLTAzCES
	 kbLxCivf7NkvtMFDuIbmOEr+aeX5Js/yyi/DCRJk4m8TvcxydNj99cc2YmThP7x9JX4MI
	 M8mUJPbpsLUzbe9gxUCP+u1rj0t9WdVaKIHvKIgkWzcd6e+58Cix0ai722kEMoM1U276Z
	 jX0uteZ4auSWelfWhujNJfl75OT5Sbq1vqVUKzN+iaTKHrd0aNIFpo3OnjALXwDQGcY0L
	 OjOJruSpQJaXEB8oe25Q0w31ykVbUdQ+wblU/gqJXwdSk6/vyzkP/GTWFKtc2AhqcMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=bOFofbj5j9qbumTr5sHayRq/UAUH0YP8ZMfsgMxTOV8=;
	b=NFq+sk0e0L4UnBSXAwNtQRf3oHwwLQPJSDmcYD3y2eSwFDjoc8RjUz782zwx+C6nOnQP
	 LpIyzh+PYMSbPzTi2Z1Qf+qsFa5C0B1RL1XRXqTffdaWe4ciRABQUBbIHr9TCsXjfDWsp
	 Dck7dkpd/mk0rldg4AMajpCwf/HuSayqZuc/KTrx9W3W0xBViEIiE5cYFZ0DkA+vGaQfP
	 mIT8LwDR65oSCHNVGyYTYJoWNHlNTYOM8nCB6u10xScOvFFf74dCiGbz1VWeARktYbGZK
	 el5Vx3dof3bI0s/GuUfbwt/Tp5fyA3aEFdrT8vRBnu8Tq4VEzFB1ZVjQk3zJaoJq+2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UPL6BT1N;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD667606A335
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 17:44:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD667606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UPL6BT1N
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38ab58f2d41so13167808eec.0
        for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 09:44:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798479843; x=1799084643; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bOFofbj5j9qbumTr5sHayRq/UAUH0YP8ZMfsgMxTOV8=;
        b=UPL6BT1NUpPCaJGRCJ0kYc4ZGYyiq+j5hm8ZWOAM8LyJNe6io5UCLpzy1KjJWvZFWr
         bVQuwa+B/u52opnZAFva3ZxVeE/o56WkbFcGlWUoqF0fx1PVjRzTkVSVfRxd6J4fOyr2
         r2or8TA0pbyuWQEfoT9Q5jk7bVPbuWVSymNLl7SKbSujpVeGl9pzmI03DTKb3ZJYGJlr
         w5F8cY4ck/yvlaM0YN/cuJ4WHjvpdJYqi8axGEF+55TksPRsnKYxHJyeSIS2rEn26jb4
         w8KOKv+LmAvYKbVxauMPOtqzou4frlMlufZwGeL1fFhYpbGvJtkjSlOGogMiGTFvUnts
         pFfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479843; x=1799084643;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bOFofbj5j9qbumTr5sHayRq/UAUH0YP8ZMfsgMxTOV8=;
        b=WksXMU2+tag0nklWQ5Hr6vwHJ8hEJFB1X0PIzBY8RKMaYzvm7BwJ6xhLW5wlLAmayp
         eUclSJPcVopvnUH9ZLY8l6k6WLQLOHlS1aaI4dQRJf3B+V9RKk0K4vdDcmgoSae94PeF
         7c87b0QQ9PajBzykYoLtfGdXeXCHEpfk8xBb0mBTD/7aOFcT7btTAWhYYPcPAradCIyc
         +n6JDB15OeY/e6XFyd0OdiiVrX2kh7xr89crcGoA+H6Miaeo8Xn5jO/sOr6mqsvb0RLj
         XGLhrQkQ0jINpbk0iTqZzpWCAxqsWiR5kaTNnJ9V1hLS5tLAU/IR7QO/WIMcbkVwLKYI
         G0+w==
X-Gm-Message-State: AB4q+uGzRXPSo1/qRUFulW4Wmzqs1iu26WjvbEqZjc6nfScCvcFYwGQV
	xUcSxUd2rLBTAeLZ1DG5W0cZC08GZ8WDy5QRY5pAkEMQHRnCexMXhttIP5VkpMd0Bxiysu8A8xv
	LLJijSoc=
X-Gm-Gg: AZFdTZfejfm/2+/nY4UMfOYvLNY4PGxftZIne7KMzmhXF1x74npG1PLBVksI/Ic5vZH
	aw1cNQHdYxqW6Sq34UasHlq28MBOKIJHRYxnbfmj5uWia8WULy7SFpUP7Fl3Ar2A8rt/gMjyKTM
	5tnXuFT9QIx8ly+eLtd7e4I8u3hURV8ACvHXvOSrQwAcbXb4VrmUOXu80hXIf5paudnvMEyUTMy
	gjxxv6iOvJuNCVqifYRPbyjNpJG/dUKopgPik/05UhUsC07+GqnAu9TglszXCu2qfoPBfDueC1+
	SnqA+SRrRoamdq0j5542zm4pfBd2Fv0zWlCE7dzU1EAPReEyXX0EeIvP27S2qiT91znyL37RoF/
	JO1s6hcwPvK9Li745r1NvD3y22RKqcFT2S4oDtVVUEBS+OgaUTZd/xxFqJK9dmIFxqmQ/pr5+VP
	kaN8eaKOytpK6RQJQxLTbHtrQ/dKEFwTUKoFszkbPJj5uAK2zzawX0zNte5rrzFoaH5M69ge5MV
	U3dPk/kM2nTEX37i/xmRuyOYUq/8iIRe2xbJ4WyNLejToLHEFQU89wHp6Eli9Z0nI1xJrg67/8y
	ME3Fck41kXeOi5yfEALD3Dcq13d6f58Ec1P48eTwLps1cNGRs3+mrBEMvWtLQHqRZsdCUTVMSZC
	/tyaTwDD6snG91QQuiKIiMkdzvFhc0vAjjG7lf10dstGrlGTZcXb+sg9695/ko2V1T1n0fy3c
X-Received: by 2002:a05:7301:3e1b:b0:38d:36bc:73a3 with SMTP id 5a478bee46e88-38d36bc7b19mr14242546eec.23.1798479842841;
        Mon, 28 Dec 2026 09:44:02 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm29103784eec.18.2026.12.28.09.44.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:44:02 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Brahmajit Das <listout@listout.xyz>
Cc: linux-block@vger.kernel.org, ming.lei@redhat.com, bvanassche@acm.org, 
 syzbot+0c1cc7a4dd90af186bc8@syzkaller.appspotmail.com, 
 Brahmajit Das <bdas@suse.de>
In-Reply-To: <20261227055959.1032359-1-listout@listout.xyz>
References: <20261227055959.1032359-1-listout@listout.xyz>
Subject: Re: [PATCH v4] block: release freeze lockdep maps before the
 freeze state can change
Message-Id: <179847984208.34732.3506679387331502734.b4-ty@b4>
Date: Mon, 28 Dec 2026 10:44:02 -0700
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

On Sun, 27 Dec 2026 11:29:59 +0530, Brahmajit Das wrote:
> blk_unfreeze_release_lock() decides which lockdep maps to release from
> q->mq_freeze_disk_dead and q->mq_freeze_queue_dying. They are recorded
> by blk_freeze_set_owner() when a freeze starts at depth zero.
> 
> blk_mq_unfreeze_queue_nomemrestore() reads them after
> __blk_mq_unfreeze_queue() has dropped mq_freeze_lock, when the freeze
> depth may already be zero. A concurrent freezer can then start a new
> freeze and overwrite both fields, so the release no longer matches the
> acquire. syzbot hit this with device-mapper: TABLE_LOAD froze the queue
> of a not yet registered disk (only q_lockdep_map is acquired), and a
> concurrent DEV_REMOVE ran blk_mark_disk_dead(), which set
> QUEUE_FLAG_DYING and started a new freeze before TABLE_LOAD released
> q_lockdep_map:
> 
> [...]

Applied to block-7.5, thanks!

[1/1] block: release freeze lockdep maps before the freeze state can change
      commit: 03468d7012729846095142e52c48f5dfc36b7a81

Best regards,
-- 
Jens Axboe



