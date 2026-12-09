Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785414;
	b=qhgWWgMp9aeDOQUUoT2+H2nt9BKma173a/N/tplsSZj17UCDvC3XOaEOiumfRDH5FVPZ
	 3o9ejW9c58scJnvzw+hGO6bhYLXmtxRU64ZtD+TaoDw1eSXVAkDhYItlIW/92wde9bflM
	 yUsUnVh/9szjRpnA+JdHA+2ZBBTlFNO5BL48b+8zh8M/f2YWZDYbgGO8+xuW9qL6UK6FM
	 MIRfvojM4/EKnvBxxytDO2369ZPmrpia5iaEW1s+/ko5BPatiQTiT8pmABtVqSETSuwN9
	 uThQjNB/rngwentH7SZeHKjTKKoP3cXVIUziZytzEL0vWU1krp7bLbzI0NGbAmiiAlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=WhWXCNGExH+Y0m5iVJ3jKqI8ubrmvyIpBLOzuQUre6c=;
	b=tkZ3MvE6zKdgsnU8m8QOznptDCqguc1xph3DxBAVEg7L2/yxAH1K5rW02I3ju3ridS7h
	 +qZWx10PsDhV0JAI/6eLLQFtg6RoJzMmIhC3zLTq6OQA3/aXEkvIaumCcAougjwaceegw
	 jTuDm+l7e93+VdnmtYbZnuxGgRFnbozBghnLiF8C2b+hj181FAKX6iBjuzjHq3vVo1WBA
	 6Ga32EOpA4w74vje8IhSAUXRDvci+SNtpkF8KVx5dFzQCekMQ5kj2yBejNJaCjMaccp4V
	 jutveonk6SSGqk+4HF/iC1cRLtP1XPnMWstEBXDvlQgmIrsDQIs/kr7+wdasN3omepQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=eaYTmk81;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14219606A32D
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 03:03:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14219606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=eaYTmk81
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1a3c08d6928so701870c88.0
        for <linux-block@vger.kernel.org>; Tue, 08 Dec 2026 19:03:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796785413; x=1797390213; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WhWXCNGExH+Y0m5iVJ3jKqI8ubrmvyIpBLOzuQUre6c=;
        b=eaYTmk81MxikUmoOYdkyyzTffspxhNGrAMCEFEGkRCCbmpgPSzNUG7hKYKYDvd4W7F
         wPbHHwF2Nc944Glf9hhdSlb2EZjvmQEYgK0GpX3Ftf66a4rV0LDyj3sIGTX1XABeQVC3
         7lEHZM5sDkkL9w7rlkq7XsFNBumfoVqI2W2ZZ60dxAWNiB8kM10LdX4LSEc4idDQbAPk
         BYEodUe8+sJ+L9CHKjV4eGZDKWWV4yreoBXB79slPSmCAuSxhAs1/GgUdShPDis5ocwh
         n8KMM9igvKbMGVktt6ppKqV+ApIEV6Za+qMSo53Yg3m1Tq78xbTBRlXGzo5Xyja67l5D
         LHJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785413; x=1797390213;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WhWXCNGExH+Y0m5iVJ3jKqI8ubrmvyIpBLOzuQUre6c=;
        b=SFkbNFMaKcjkWVyWIvZWeNqWAoUzxxfGNtCZfAUncBhUNFdiM1FsG0vY3e1aYzS7OM
         PLNmsXj1B7A/Zq5eJHOaALWA76gbp+MJR7CLCD+wG536cGxkUWuZ/00q8utVT1qaRFJO
         pcrJW0PZVS8hZ5ZsPW15HLAjF2YZWV1rCFUAE+5ydtpwJQHn6X/CFXmVJMVQFuY+gH2L
         pArYRjUDl+vO7ly0zdKlmMfKfdFQo7gvtuKGUNYSvTvuSe6R7JW/3MmzyU+VGODRPSFd
         EnjIAL7HiRsla/j2HRUWlXPgnP6JeucvW6Ycy9kG7+gJ1wguunfo/MbncupfdH6OYmbg
         nlWA==
X-Gm-Message-State: APuU4Z8Jsyd1HMbWGDCueSUg9p6PKCQF3OvtXD38u+JAO0rDeKitvb0f
	xnSs8M/dtnNOB4Hi2ny0fNr2pxNQiKZgygh0k/8NIcl9688Lz9NwbOi2BYuGDBmIb54=
X-Gm-Gg: AZFdTZcYGKSeON54E8oS/wy2xdczMWvUBpj2TAkk0FAXFIqvabEpFWwJcBZFI0PWmD8
	TtNenhKLYE+s9pRBsCnG00s/G9VxG7WeOdRTLb80LurbP3tb2nDNZcx3k4AR9bNwmzQ8TKscFnv
	c+UUrA2muTHy0n6vSpq2h2CokcIgj3yS0Ovs3AFzu53l8AEbpWuat3K9IEYmTfLXCZJq8RGXPxg
	Vr63TUACqBgic9GZMGAUj+J3cQHVc7SOsPHgSCpn8MkVK3bOXMO0q8FhT8+Ai8qe/z7iFqBeRLP
	N2pw5CJlXkXno2sF50eHXZKqYQXqwHD0KF4KlJivzF/VV8RRAFQzzspsY431mDLqgdQLUQ+vNPM
	wn6hUbkQVMOR7GZd2S3ZvOmr9ZNzY3G+ay71hFOzontKktei/R0nA+i5vO3XsqAq+xGwZ2HSvQ9
	8jSpc71wDBa4hMiqO+G3RIYuquBMbDhH/z45SDRHoUJR7U9L2hQUts0e4zse69H15xyWlWv/c1H
	t4qH+iOIjjMnwpJKWriAn3HFexkff39IhIR3K7DJNPF27LjLUTqlY4RPOfogad309WcexnHb5nW
	gJoAwlLz4K7/M+DdzjtGcsHcNugcucQ6vVrSVij01WheIae0fEA3KJy11AYRKj7VhofYS7+Vddj
	keW21NdWZqIVth5Uh6kHgNpEZ2rXCsk8Bvci2ypcRtw2tfyRCRfkPIZ/TSg0q/rgz/wWnUg==
X-Received: by 2002:a05:7022:b1d2:20b0:1b5:5a81:d388 with SMTP id a92af1059eb24-1b5fe6fbdc2mr903515c88.4.1796785412802;
        Tue, 08 Dec 2026 19:03:32 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe693ea6sm3130853c88.11.2026.12.08.19.03.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:03:32 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: linux-block@vger.kernel.org, Ming Lei <tom.leiming@gmail.com>
Cc: Caleb Sander Mateos <csander@purestorage.com>, 
 Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
In-Reply-To: <20261203003236.1514775-1-tom.leiming@gmail.com>
References: <20261203003236.1514775-1-tom.leiming@gmail.com>
Subject: Re: [PATCH v4 0/5] ublk: fix completion of short READ/WRITE
Message-Id: <179678541204.9288.8819970128713978768.b4-ty@b4>
Date: Tue, 08 Dec 2026 20:03:32 -0700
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


On Wed, 02 Dec 2026 18:32:29 -0600, Ming Lei wrote:
> Since commit a8a79eba22dc ("ublk: lift checks out of
> ublk_{,un}map_io()"), a short result from the ublk server is ignored for
> WRITE, and for READ on user copy, zero copy, auto buffer registration
> and shmem zero copy devices: the request is completed in full.
> 
> Patch 1 fixes the kublk stripe target to commit the full length.
> 
> [...]

Applied, thanks!

[1/5] selftests: ublk: complete a striped request with its full length
      commit: d538cac22813541df4e5fae129b35e20f51b7975
[2/5] ublk: fail READ/WRITE if the result from the server is invalid
      commit: fe48d1a8408ebc48459c864597533d7841818507
[3/5] ublk: don't complete a short request in full
      commit: 2dd900656b484f73117d7dd56e67f5ab7ca2f100
[4/5] ublk: fail a short zone append
      commit: b5c19891e3117809460b16a82a2bbc9518d8ac53
[5/5] selftests: ublk: test that a short request isn't completed in full
      commit: 5db33d25592c2761e072637f274e1e1071190ca0

Best regards,
-- 
Jens Axboe



