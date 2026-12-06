Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796535352;
	b=hxU4+M1X9zSrYvCx/w2J1MAJwYiJhEg492zd5uOo50wOiUf3yEH9aSLbpqiflWs76fFy
	 SxW3ui4w72tTqkrzMunOw6kX7bK92xOTBZzbDz7SWTsTI7xGAgpgQZjUhq3h0TY9i1PiJ
	 wL6sizzYYSeaWD6HbASeFhen5lQamlWJCTpafSTqlj+rI5EiRMRqqdumzRjEV8sVJWsuE
	 q4VYYxgNzNfM2ju8nLPsn1t2y8Og87EiEdGAWiHiV8kUcRldgO01ACxqek8QfEJ0lZeHh
	 eyWzvkMA7u0xdNShwKKz+35yfTSlZ37ZfrI++xtGeXKu3AL4v4Og4o0wLGhMjGvuZEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796535352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Ycoegyx9DfS3WBtsy7gKR6ANqIwNG13wEld7z1zu4Lk=;
	b=sTQIpAqVaYStDAudNrJG8gRyOZ+8XbuZVLiWsrKAqRJCMUi8auKxkTnn1TlrM9AC990m
	 Ihgj9Ye0EMuEYCCfxldcGknAG+6WtnspqnGLM1ys1bUZw0azgdy+bgwEBeOU1FuxMtclf
	 QDRRlW2w4apo5g95Q8eiqWx9x17kujIDwsLqPVEP/lhm8/1bVW4Z3/BS3BQh49oqCXdkj
	 WokQO5QFmO1cXCn4ATh36fGuGnN7VdMhN9RMSVNMMtl77Vaz749OmtAdvmkX4CeTAsgAQ
	 MlvjKfhtx6/RnGKOqPb7DKjgBuwsPZTH+Zb+Ca+Ti4Nu4P4qxkehtSAnYuhCuani4ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Jv0ZO3Yy;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C1E5606A31F
	for <linux-block@vger.kernel.org>; Sun,  6 Dec 2026 05:35:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C1E5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Jv0ZO3Yy
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1a3c08d6928so3392105c88.0
        for <linux-block@vger.kernel.org>; Sat, 05 Dec 2026 21:35:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796535352; x=1797140152; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ycoegyx9DfS3WBtsy7gKR6ANqIwNG13wEld7z1zu4Lk=;
        b=Jv0ZO3YyswZbO7TmlPFVe9xqTDa9gdAJIfeCJw8UrXYeyilUrArPCRiFvJFg34Ie7a
         lg58i166z/vHFYChD1NUyzlgccxm3byR8yOUKISiDr3iL/gSMZQ0nbgg9cbrGFLNz3YF
         0Qe0uUBhSpEL5Ls8rM3ftQxBML641b/o34R7w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796535352; x=1797140152;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ycoegyx9DfS3WBtsy7gKR6ANqIwNG13wEld7z1zu4Lk=;
        b=IYiSdsOSmi1LqbNY57jGS3ommxpjjQFoWYEG19bJGD5NBn/OZ71aLeFUFUcQwwcxk4
         s0Lp5SbuIfpxJLkabG/vx2IGewIW6vcUPKgJMbwDZwXySLClnqaTNqNeZfV+4MES5/x5
         TsjJi5cc8YoHZD0gxdhjRRahXIKAQ6rbRN2GFyvCqZJfy5q1mtaIhF8lA6gpAEvar8Xs
         aYrWLTLJmK4EJsDV730mQ66f3aLOzAH/1s+YjkaLc7IqfFKbl76Mcd9SNLcZAKuYYam3
         yxoRt1jTkNuazDdWw5P8Gw4X1Ts7Uqfrv9RSB/J2BHF5PMYbdTwhOLjMGqjfw443lqmW
         3c4A==
X-Forwarded-Encrypted: i=1; AL+hErHJLYMOwuLNmLfmfaZFl1DGtZdtJhqNE31GP6TTG9KY/NTa50ucRxDP7TkwMvAncdDiylmi+/+TKEpGqw==@vger.kernel.org
X-Gm-Message-State: APuU4Z863d36wdmw0pZ0wRdsxFFIu12hj/BVB3EqPc8Q7ZU4V/nsgRTu
	ow0irrU8f080zRMpzkHXTR5DSz+KsVnihk2jPBl+Tyy3HpW2S0cO3j3yxblpIeeXBxV7SGDYr4m
	CtcI=
X-Gm-Gg: AZFdTZcdvjF1KIXqsSmZZ4zVDvHOqHrpGkNZU832pt7CPmdyWdxbKzrFNkLWXHGKqk4
	5yj/O4dLeoUysnplGQYmP5edh7GEcOq3yxK39PJ4qKV+acFUBX7pCbDauMdCLpbqLANjfyfohez
	pUCHYMfv05ha0d4Rf00ItGA8FSmQtHjSCzHu6Lzp8TFMx1vGsUBUjoW3jRnt8d3oOzbQ4tcj1Uc
	TCCua4iCHWBAEowXpI4ASYUL2GWrfbRQN09NS5IfgHRcAoXShRKkyKan3//7oIRYqxXNnaOtuB6
	Ggy29Q3Bhu1Hs7WWoH1JiPsaUMUwMV2HWg2qDOeORENqjvSdC2ofCmevwp66vokrCSEB8W95pxC
	/52FrxCyREMZNfwY+bvtKjbE5lVWe7LngMoG/ZiLtsS/d2QcKuOYMLbZXFF2QFoV3vpiqHoImwH
	A3r4f31T/ktPeupK4slagl7x/XQJEbhQPlhdPOdqYg6el7tig9gDR/aEO3+ZtVVI0QRUZlEW0ZF
	OTl36SEJDiz4SYxoKBIep3ic2G+VRL1VTd9KOYohQdQXnEwIh6thcUHd4ZgQX4NTQRym0YKAlYx
	OA3Bptng8h5EPcr3jq4t4d7kh0uW8RVVuR2aQh48OrQmD7sL7nVb+76zUb1TSMqymCTn
X-Received: by 2002:a05:701a:c9dd:10b0:1af:16c4:d06b with SMTP id a92af1059eb24-1b5d71035b9mr6282428c88.10.1796535351776;
        Sat, 05 Dec 2026 21:35:51 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:b038:d139:bc86:b03e])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d04e7sm22829904c88.1.2026.12.05.21.35.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:35:51 -0800 (PST)
Date: Sun, 6 Dec 2026 14:35:47 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Hongfeng Chen <hongfengchen@xiaomi.com>, 
	Barry Song <baohua@kernel.org>, Minchan Kim <minchan@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-mm@kvack.org, 
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: Re: [PATCH v2] zram: keep the hot statistics per CPU
Message-ID: <axTz9ORI72HJ34d-@google.com>
References: <20261124001128.7408D1F000C6@smtp.kernel.org>
 <20261206052927.2499698-1-senozhatsky@chromium.org>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206052927.2499698-1-senozhatsky@chromium.org>

On (26/12/06 14:29), Sergey Senozhatsky wrote:
> When several processes free swapped out memory at the same time, e.g.  on
> munmap() or exit, all CPUs update pages_stored, compr_data_size,
> same_pages, huge_pages, huge_pages_since and notify_free stats, so the
> cachelines bounce a lot [1].  Keep the six counters per CPU instead, as
> s64 + u64_stats_sync updated with preemption disabled.
> 
> munmap() test:
>                   before     after
>   4 x 256 MiB     18.69 ms   14.12 ms   (-24%)
>   8 x 128 MiB     14.82 ms   10.09 ms   (-32%)
> 
> Link: https://patch.msgid.link/20261123054746.2579253-3-senozhatsky@chromium.org
> Link: https://lore.kernel.org/20261017031542.3504947-1-hongfengchen@xiaomi.com [1]
> Signed-off-by: Hongfeng Chen <hongfengchen@xiaomi.com>
> Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
> Co-developed-by: Hongfeng Chen <hongfengchen@xiaomi.com>

Andrew, can you please replace 25-new.git/tree/patches/zram-keep-the-hot-statistics-per-cpu.patch
with this patch?
