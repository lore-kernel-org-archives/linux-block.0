Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303337;
	b=TjubjPluPD6JXn/fTF7P9Kr5HbnuqaRefta7ARkDzuyLEDIxa0V7WP5eym7anILLV/JI
	 A46gAydZwf1kmaKKgdZOh9pIpxp7pOAHJni9PBXsvafGuodM4jSN9iS0Wnugn0EH2d2eI
	 d7QMlFdE3BiGK/+EbXlWNXYWr2zDBHVO7qnNvj3/96zbT3RlsviERYiMga0GlBqq7lrUu
	 MMcRUOaDoHz6HKI+ovblDtF2s8KIG0URQEhD59dkd8JhRGH/lmiWKXp7BFbc32CK4Vs4h
	 QdNpO4I35Mtzf48UF5HXz6lop1K6UncILIajXNXII4SnRshTf/cKOOBSn7BWbSzAUEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=go2tHpFUe/yhwHnVQUwQLtdx/NsunoIMQLOyczj24JE=;
	b=2ouZMY5DmHpvh9pnxDFExDrdzYkEIKs3eSAXbROkWJL+cO1++2tzZUr/L6N6k3RM7jqm
	 Qe2znE5lX2P4gSQoFeIWtlYjnnlqvQpjoiIkT4hpI+lJ/7EcD1+cfzd88TdiFAy2HVtwq
	 Oq0CFP81mhpCKhfjNBS1qhcRv5ei0mYyS8OzS7uOmBwHWDmlyb9Z8HI7CKAQ5u7Hk2lql
	 8SmpX4bA14wh9EzMbWcpZy8Uv2cwrF3NGaKsOeULUnaafv1fwCCEHuZqwu5NyG1E85XYq
	 olaJ0F4DAaR39QTCSvNGTnyhfcMfcNsvDfeCng3tMMWuEqniDU/oyOiiudwbEXaDtqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HDaYhFpv;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF9E5606A322
	for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 02:55:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF9E5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HDaYhFpv
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso423080c88.1
        for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 18:55:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797303336; x=1797908136; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=go2tHpFUe/yhwHnVQUwQLtdx/NsunoIMQLOyczj24JE=;
        b=HDaYhFpv6Kte5Ef1OytePmIRDDaEGRfWB56F53ynxvqo5ogdYYx7zIHEm0Di1VOqyP
         XsBMdoiZnTTiKqvUnIU4sQy1qho1hUEV1CTVJ8bI+3ayKfn1jUdYkbkGuW6j/fnF27LB
         F1iFe2Zyf5PBfXgDGePNSXem6n+mOWoSQrKUdFJJ3BCY4A0DXkrcMhKtWQFZmduLJbNq
         2dRJH+erkYCrsuXscv/H1oQPFBQYQjI6trEzTLXCTxSS1n2C3/W6e7Z1djAaB8h1pl0F
         4OTZH4xVxTIVienf2871WLRMmTdZHDV9D8e04CwN9dD9EDdZrtMh8rKM0izulEIANTA6
         wNtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797303336; x=1797908136;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=go2tHpFUe/yhwHnVQUwQLtdx/NsunoIMQLOyczj24JE=;
        b=iB41ZtbDd6s3E9DFKsUH1YwHoxOGLrDTzbKPyBLf0K8pyn/6jJHGNE+y/KvEAo82lR
         HOSKfULhwVLdko0KgPDsfDTZN0fo8h7xeuPagxIswufBdNqY2h1jzj1MAq7W4MefztB/
         sP+KiHEXUw89BCj0vIrwLvmKYepAyjo6n+vgWl0iLce317naSmliAV6XmczvfONrTEPM
         MXKuK+rdSCSwknz2yL3R8llFVcim0UTv0TGThpe5JEVCuz0n5VvcDGkgaeoL4NFLt3L3
         lVpPp2jzjN57xXTfZ1/xU8q3dUFd1IH5S+fX8f9NPWQksdx5pKC6KBHHRy03nQfXXLAK
         GOdQ==
X-Gm-Message-State: APuU4Z/KBR9MYwgoFIABUlGVPBn58pgur6pMpfXBFeY582iZiJDB+PQ0
	Na+y0IF6kvD6MEkkSQi8AdQYxXDuypp/p4gIbREFHNyKnYYJjyPz1cqvxqpKiM0CQgw=
X-Gm-Gg: AZFdTZcebI5v738x/UnhEp0sjns0QYtPnn0Q1de8Q7h9Z7QvKYW/VqeP7Q7t88HqJQr
	YbPiPhJ/6PraoDySkqHF1uG+FsZvmDa9g2feCV85/2B7cDODpxOOOAj0evmMs/cqG80m1gfrxTx
	bF8ffl+WwlklkheLytAZP09144kT535oWvFn5PI4lGMZFW4TH2JzTTguo63cfNPI87gvnPAVHY4
	wk4pgmR6oM2O4H5QoSyyRjBobTPnUjUecowl37vKmq9wvxq4OmOAfncerbDys/gVWLVAzQhzT4z
	4GgcizZNmmW9vjDJzaX8y53RR45CghQtk/dnLPi8EaHhWASLd6RRKhVlPE1b0i+3cMSI5kIpekv
	9n2810RKj3CzRsQjXwKkfz5ayOrzOUqeQTiL4khYCSzto2fDEMOEoNgmg1ugX/ww5Ac2aHWwMz4
	sQI8KG/E6gqMRpIVrAn1I3dNW/gLTgBN8/JinRRmBbTg8NiQVS2V6iJ1kbeJh5tTF+lAFmIXTvl
	ubbfIsHB37Xq/DYzKw+xdR0oIE8W5w6+0UPwG/dCTw6OjhmRfB6ntjwww2pWXgqDjEaQwXQBve2
	2kPe+5t5JIRuBhCNOI+xGYlfIQkp1Jg2Gg3pnsm0K5yXSAYxnuiGP2r+tN8ilKVyG80LKrCjzwV
	MP1kW2xBS5ClQzV2PfKHOZq08ihcUGISH+WNZ6gRPrM83N/FO
X-Received: by 2002:a05:7022:103:b0:1b6:2eff:957 with SMTP id a92af1059eb24-1b783c3f90cmr792443c88.30.1797303335963;
        Mon, 14 Dec 2026 18:55:35 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d92absm1117803c88.13.2026.12.14.18.55.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 18:55:35 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Ming Lei <tom.leiming@gmail.com>, Bin Luo <luob87709@gmail.com>
Cc: linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261214033358.494-1-luob87709@gmail.com>
References: <20261214033358.494-1-luob87709@gmail.com>
Subject: Re: [PATCH v2] ublk: prevent starting a device after deletion
 begins
Message-Id: <179730333507.1232817.13423618653215137793.b4-ty@b4>
Date: Mon, 14 Dec 2026 19:55:35 -0700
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


On Mon, 14 Dec 2026 11:33:58 +0800, Bin Luo wrote:
> In ublk_ctrl_del_dev(), UB_STATE_DELETED is claimed atomically before
> calling ublk_remove(), which runs ublk_stop_dev() and then
> cdev_device_del(). When no server holds /dev/ublkcN open at the time
> ublk_stop_dev() runs, ublk_get_ch_file() returns NULL so
> UB_STATE_STOPPING is not set and nr_queue_ready waiters are not woken.
> 
> Before cdev_device_del() finishes unregistering the character device, a
> concurrent open() on /dev/ublkcN can succeed while pinning ub->cdev_dev
> via cdev_get(). After DEL_DEV_ASYNC returns 0 and removes /dev/ublkcN,
> that server can still submit FETCH requests and issue
> UBLK_U_CMD_START_DEV. Because ublk_ctrl_start_dev() checks
> UB_STATE_STOPPING but not UB_STATE_DELETED, it allocates and calls
> add_disk() for /dev/ublkbN on an already-deleted device.
> 
> [...]

Applied, thanks!

[1/1] ublk: prevent starting a device after deletion begins
      commit: f0d3edf210feb89bd99a8c27e64fb0e1a73ae1de

Best regards,
-- 
Jens Axboe



