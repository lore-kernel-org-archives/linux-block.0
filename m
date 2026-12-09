Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786533;
	b=Ax/N/lQ2FFOGJztBAoEokUuw3AoldWzu4VYCNvCaKJRLEz/NbBQ1bhlwbuRWYXtdgNPG
	 9kgrh88R0/W+u+iqc24FZ1AGpWF2887c1uY4GgOyre5MmWO3SCv7TV6wSQTVs3crUww9J
	 xdVYFyeSSQpyZ2wUFOPVX0x4DdCzoYX4s+aWiD2LddKtqz+PWj1HbdPaOOVJqJIet3clt
	 r78zJp06MbdNkeOjaqgTj5D1fQP2GupoxzsweLyc7QCCUP4lMzbVSqxDVPxdvxprMCFnN
	 eNLrY28/jI2cOOpgkT8Hbo0uKnMNLXbXH2lM7o0a+flFHhJvKgoo/5TkNdMLnfKLvsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=5Fj8e7ISzJPb36W/8glr4ITW6ZgyLuCIzrLj1FTqgmk=;
	b=MAplKOVjGFFJO4vSpe5E+EKvxegEKOr2Lsa2vdlJt06vSqVk/HOjw87/mARZCi0NeVNl
	 6rSeLNjsBvZdLwBNi8EgpgdLtSz069Hj50J8Xrb5n8g1A6gcT6vogVh6/m8/hbBG8lTmh
	 HqJtQ3aKfmECwOiBkJb6mEgzm5/GVgTfOMzpWgJEXcVLraM3RoQ1TEt9mqGKYbVPvdkQx
	 b07UeC26HZeuKajlZtwD5kjUSnGGXeTyw0suGNaYZuZikOcPavDtImc7pXxVeoK0+GSMT
	 lS9kPe6IZeUFKX6rd07A2S5ukVGoIYcl3O8GrdHJ0BQ8ICIzBBt9IEzGp0clGcnjJ+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=jrfKis+G;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F23F606A685
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 03:22:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F23F606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=jrfKis+G
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33fb4680717so1030054eec.1
        for <linux-block@vger.kernel.org>; Tue, 08 Dec 2026 19:22:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796786532; x=1797391332; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Fj8e7ISzJPb36W/8glr4ITW6ZgyLuCIzrLj1FTqgmk=;
        b=jrfKis+G9czYbjuGtwX7SJraBLRE4Xrp5nPkjgJbzunoHcAzbMZ1RRF7zFPyQfD1R5
         1oEP30OeZmG1xZk0JSO8kRif3H7wBKE5m0rYHmhY+GtO1INvBl1kIK9sXmlZSefuuHhO
         VAyRfl0mz8excAGdXZpRwdv4vUM8aYE40ItlcXmIyxbXBmkkd+fG4a5tqa4tMwbdOdEY
         XGVzUgI5QS+zKeP6Z3hkxn4UKJz2gWqi0WwYvUNyFRC+lNkQDWJsrApxrYNovePhlW6E
         vWRGAbIHbbsVcluaZ4SigcYr4lx6QQft9xEmAwsOEGSys0AVw1sYpzlvWV0yhrVySP/B
         LK+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796786532; x=1797391332;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5Fj8e7ISzJPb36W/8glr4ITW6ZgyLuCIzrLj1FTqgmk=;
        b=QnkM+xKpS7J2Ng4V4FQqxN9wvPeVN9GroBX6OrgjBU2e7flPV6DGgG4Fpt679yIXFT
         g9bWTdGjisagArUW/sYft2b3n2ytcqzOhFfZid3tLdf+c++6OG0SO4HBl5ET6KNPhmzI
         VVEQJPfBuWWd4vBN5dF4E3T9qMi0u/ltz1vS/pm0PwKwlrKFhxAdkzTCzdsbkpWhjVl4
         yLWCFHipTKcf9HMbvy44KcwlpfiEuj2/wmxFa1Mo4x2bqE2y574R40aSpgvvaT2CsONm
         ygLw8uaL8cHbAwEURd9iPW+wteQ5yIzfElqBKwEz66mGskZgiUmKhARtf7CgZmFo9Kue
         nxMA==
X-Gm-Message-State: AB4q+uH4poAUT5TJmwrI0FmWV+fdLmxm1GOXQ1IQpIVFMc2JByqzh0nn
	02y5p4l07OqOsKkbiXtZTKYbVycEkD1oEKD7Yp/YqGTBnetpVIRfi/0FXNptAcFa/qE=
X-Gm-Gg: AZFdTZcIdtrqaJ+5q4jTfG9saVk4j1Gr9QuHu3QKNm5e1rQajkXRzM6Y/OYFlLdeOBr
	NViaZGc9qTs61l19C/oTiBgykHRq0DXCx50IiW5P2q2XGRY4afTMcmbpn8xOGTelp1ohAPlhpgo
	XrhsL3ug3WjplEeF7mjqweGBS8WXFz7NtGgPUvvANlH70WR/gE1KH/+/Q56/Q3AMMuM/E2r5eJY
	eTgsVg/lzTov0QBXsK+Pvj0TLrP3yO4r2LpPCt7Q52xKgkGO2QUOrmtq+b3+WogvjYaHEAw6yOu
	9+piArRpFYjzCjGGPfzmvUFVPdoAlg/cPoGUACzyts88KXb9YYhqenjGl3iLYpzw06O9npkY/Ut
	lbpnrjDYJurtqqDx+RVn14xlJfsOhWMlNBdSRfKoKsx/bxJULSe2s9IlPwIF80MjfaNiVtqs1n/
	xybbIkilcLRM3uPHf9ygg6e4xCYT5TXrIuFvsI2xml215MRF9I6x2Z6I/KsZaIjFVwCkZdPVHv5
	lHbFnV/AOfQdl2xnW/WDish5Ijpudvrqz+1UGMa3bL2PaXobXnXeaISmdGAMpwcJoT2+Yd65Kln
	SlUxK81JBF6ShEj8HHsqtZVNbUdYPwXcSMqw7P7Kn2541WQi9AOfIVomDQpt7QrujtM4O2xvnD+
	XS7w7xA/K6fNtotXbIFt0Zp4EdbA3ywgKMQhaxtAHvDJEf12Y
X-Received: by 2002:a05:693c:40d9:b0:387:4867:8052 with SMTP id 5a478bee46e88-389bc104d05mr1589675eec.0.1796786532427;
        Tue, 08 Dec 2026 19:22:12 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm6626247eec.3.2026.12.08.19.22.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:22:11 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: linux-block@vger.kernel.org, Zhenwen Liang <zhenwenliang@google.com>
Cc: Christoph Hellwig <hch@lst.de>, Hou Tao <houtao@huaweicloud.com>, 
 Peter Zijlstra <peterz@infradead.org>, 
 "Paul E . McKenney" <paulmck@kernel.org>, linux-kernel@vger.kernel.org
In-Reply-To: <20261202162405.2044419-1-zhenwenliang@google.com>
References: <20261202162405.2044419-1-zhenwenliang@google.com>
Subject: Re: [PATCH] block: order the bi_status load after the waiter check
 in __blkdev_direct_IO()
Message-Id: <179678653160.15559.15521219466980636125.b4-ty@b4>
Date: Tue, 08 Dec 2026 20:22:11 -0700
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


On Wed, 02 Dec 2026 16:24:05 +0000, Zhenwen Liang wrote:
> In the synchronous path, __blkdev_direct_IO() checks dio->waiter and,
> once it is NULL, reads dio->bio.bi_status. When the waiter is already
> NULL on the first check, so that the task never sleeps, only a control
> dependency separates the two loads, and that does not order loads. On
> weakly ordered CPUs the submitter can then see the waiter cleared but a
> stale bi_status of 0 and report success for a failed I/O. The completion
> side already orders its bi_status store before clearing the waiter
> through the fully ordered atomic_dec_and_test().
> 
> [...]

Applied, thanks!

[1/1] block: order the bi_status load after the waiter check in __blkdev_direct_IO()
      commit: c29303629f1c8c09de962b383a14edb81d621fc7

Best regards,
-- 
Jens Axboe



