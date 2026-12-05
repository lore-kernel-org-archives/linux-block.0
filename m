Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796455405;
	b=cElDO46jIMASoTtRQNz1sJp+MjErKujYjD5M0Ps4Vt3Zgp0Is0MYebq4L2Ud1wr64d/z
	 bcieiFNDbpZdu9PsrpgVk9nJew0Av8oSFBoDibtumUcNHLVWaRT9uhD1u9yX3mhQ/QnJk
	 qhQLD1+pRtHGXZzPSCJC6awTIGMl/uRojJeyIED7yq+SjPS5Zk1mobSpwuggW9fO3AoGf
	 OYh0L2FEkC+i53rLzqFcdPiyIJiwfXj94hiHtagAmPDZ5BpZiF+GLTPfc/pp9Jge8uiwS
	 6Zvkm5Hap+zeHk38vGYzNvHEpkNH3n1NHt2XC0uzHzr/+35l/kLPNr7ScB1ChnBIFfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=GL7Sr1YZ0//rlKUC1aHTmeoYt8Z60W4t6Bm72yEkk0A=;
	b=0+wNJDjTKT4H899qHgpckTQ50SAUuMI44XYBqKO19rKvH/LT3bAY7ohTjECw3yipJ4jS
	 ICSGwz9sPnZ4ksiWWRl1/ZDFhEFeFM/B59lVaoTb/d8f/gIHA3jiSZqD1uDZzqJK49vUA
	 mQ6MvpaDMik6ArCP83SMNHqWMjfJutj42ADmnOt+yq6hfDDj0GCrO5RyrMYXcjdXM+NBN
	 6fqUHecvVGLOOLhhbuRfgVVQVioMa6a2KKNyEWFG7k6EDEthiqQRn9UwibPRmqEeOuzFP
	 iCZdYzt/oQwKFws3lSJA+9/hg/04Q5HcZthnS9RzcgFqnMD3UwN5URVPH5JiBO4IS7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e30t7xd+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F627606A32F
	for <linux-block@vger.kernel.org>; Sat,  5 Dec 2026 07:23:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F627606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e30t7xd+
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-71aea92f666so993668eaf.2
        for <linux-block@vger.kernel.org>; Fri, 04 Dec 2026 23:23:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796455404; cv=none;
        d=google.com; s=arc-20260327;
        b=s2hiJn3TrMHBgEkaI9zLpqsh+hsWWNm3q8aUVT8AsmVDu2XOzttoTeTjNKXIR6Qgq2
         7sX5qdVnoFvctvqyDoqBY+m1TdL/DX4S8nnCvc5d+xz4A8SSuSZiZ58F+F1SCPkHyt+J
         8QIQbPMwtNWOQXBWCpSnU1t5/x/j78s79RJVK+uoxa8ehds6fJJuHnZKJSEf2n2GIkJZ
         V7ga+9wN3tfK8mX6Lq9WThujYvSNSXkzSrdd2HPdUbKsg6x1VhN1WvZPkKS8Vuerffyp
         +mSdQjcyZh6o+sZARcZHme77SV0GxMkNsvYT3fmOJTayxWSmF3uIpxElvqG7DFj2Q0AA
         gsJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=GL7Sr1YZ0//rlKUC1aHTmeoYt8Z60W4t6Bm72yEkk0A=;
        fh=vp5Ds6/shKwbAsAULE1Z6O53c+GXE8cayyIbXtXxPEM=;
        b=KFeo3TzOTHEdOsd0hh8FRMX+NIt8vN/ZXKfoZ3xkde2XNjB0mMQ+bCiEkdVcHALlrl
         7aABRdMCKNeedup21r6PH/yymNCazL7kpPx4FVnRUhO8qxXEGZhO/QGdCROEVyLVjqAF
         meZtc7LmmmKWl7Ux2VVd0WK0lBF/8nbw6YEPXIyYWBh+u5qDaeVo3Q1JmXQJiy+OZLv5
         LAHioGnZEfko6b2KDCaFNvgBTCfMwmaESx6gpIu9sJtmVilfHBIblRUY0ZR+JLn96wTT
         YQDDu605itJVMnvC7VFleuLcPe6ej9Kzh71VV7zRAiJLquXFaYYl4QRgaIFlAIqlQ6qx
         4eCQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796455404; x=1797060204; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GL7Sr1YZ0//rlKUC1aHTmeoYt8Z60W4t6Bm72yEkk0A=;
        b=e30t7xd+nLAdv4ZHemF3WhkBGYmD3mWtNreN4NjT3ZR0oRBDKYcbQM7B2mZRUjwrFr
         8Pnl4QFnx4h+h8YFajC4gkIiik4a8Jav61e/NVY7ll+48bwZqm/BACYzZzz5CoKdVMCf
         nnqUb+ZUbxvpylmezET+53QCXX/yApkECFhmE4tceDOCw81CkbFw0PDKKz8AMSKlESGb
         4NklchYyK1V4izg5X+xT3lBBsCY2vOMUCDFfkP9H0G68L2wrjSH7k0EEW0+GJEVbEBuU
         xuXgN8lqJxtpNFX8ovLOfa5My+lVYEtLO/EU/ftZeuXFnjese5K8vRvDttThR3Udv6iV
         DNwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796455404; x=1797060204;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GL7Sr1YZ0//rlKUC1aHTmeoYt8Z60W4t6Bm72yEkk0A=;
        b=i0FIT5lmCDcOe3+O+8EmTZrtRd2Bmmt09A+uvmXXew97JDvRNmy7tNhVJKWcpf7svw
         mZd5OybFNf+p2bzQdFTmKTBxOh530PXYlsqNgFQMpBKSTIBWPf+v7CgRMn2q0OceSjjT
         pGFL+QC7/Gqd5MOZOruK46L2dMZnELICYJLFg1U/sbfdAXOGpRoxMTJVzgwuiL6em1oG
         eRFZbh0px8SATNAyL+B/BTALI2i0nzwHxKfhJqcxblqUs50EhGdDe5DlgtuIxHDMY0BW
         EMFNjHs3K09xU27StJ8LxkZ/GTpgAeCGteyG9wMIqW7H0pAFoiIKILcl8pAjcpo4h8Of
         HGJw==
X-Forwarded-Encrypted: i=1; AL+hErFruzNsM5MeAcL8kE7nyjpKIzBv81nwiAaTxCdE9e4QBz6emTgxSbMF/xMd5aYmIZoWgNo+gB8oIt12YA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+uKMbpuWzSRjPOhDc431YRlznTEQfDRR8cWGxJD/zfSdd6ab3s
	Vt6gefyQllFMZLCorhnscp8nH/Jc8VB37uDQPwJ712DY/jq8Q6hBZoqULfLn8IkgqgieG8gchYZ
	kDwGdupsQDd0hheuWV1FQIr2bfI5+R8M=
X-Gm-Gg: AZFdTZdAA/yf8iH3xSO8lNhuemTFVls7+DHdJsVbMRxyaxyhNTqHIX2h5linO/Q0dh+
	Bepv2X+8I9HBCHzIEF4rqT5jucVTy6VChRXnUXbzVFLbEdb5DHjCsPAmuUbQsmYQHijnoORj5GP
	bu6CdjvinJdGN+4yXCs1/vxbR7VXpAohLSCpk7Yo8urQiCcF4NgA2jaYjM/1ohnZtcdV2+18wO+
	bIeuit/q3wB5wgEOteo7EVxBd700rdyc+bC6l3j9d9ngOU7VQdYKXn8PSR5OC3hfSzv+QAlgB9g
	ioUPe62266LfBiLHzWUFm1QmWh0fnolSLyxOVH7eUBR5TyqTQrVZ0qkVZn1pLFsBburgM5ZRb0z
	KwkyoYDGJfC2UDsYKmIFVoBF78OFqNW6cVEmmjv+69lktR29bHGV47hZfWzB0t4A4283S8q1yft
	lsjqhD02TmJupgn9uoGuHBvGJyVPxzkwfmiWDV+W94vU2Geh1X+joNbt4EX+DcBjSdJp6vwB2OU
	XbCM3/uiBky9Eb7juFCfWl77lKig3IJ+fiPI8XiCxSW+3Kgyt3J6dyk7Kieygqtrx5rog==
X-Received: by 2002:a05:6820:a293:20b0:71a:cf71:eac8 with SMTP id
 006d021491bc7-71bf207cdcamr2901328eaf.57.1796455404378; Fri, 04 Dec 2026
 23:23:24 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Akash Kumar <meakash7902@gmail.com>
Date: Sat, 5 Dec 2026 12:53:13 +0530
X-Gm-Features: Aa3M54q0ixseKl4wrFR5oUh5J476gFArxyaPBmocYjyl9G5wm_gh26UU484n3hA
Message-ID: <CAH7bVTtP2sMvMZdBU27i1TXe5BUq0_5i6zymK919tLP=QfEevg@mail.gmail.com>
Subject: [LSF/MM/BPF TOPIC] Orphan MAINTAINERS entries: what happened to them
To: lsf-pc@lists.linux-foundation.org
Cc: linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

A MAINTAINERS entry marked Orphan has no current maintainer. I ask the
filesystem and storage maintainers what such an entry should trigger: a
check on who uses the code, a review date, or nothing.

LWN's article "Unmaintained filesystems as a threat vector" (28 July
2023) covers the risk. I add a comparison with entries that were
Maintained at v3.0.

I took the 921 entries with a status line in the v3.0 MAINTAINERS file
and looked each up in master by title and F: paths. This is a
preliminary first pass over all subsystems, not only filesystems and
storage. Of 37 Orphan entries, 18 are gone, 3 changed title, 8 remain
Orphan, 6 became Maintained and 2 Odd Fixes. Of 642 Maintained entries,
147 (23%) are gone. The odds ratio is 3.2 (Fisher exact p=0.001) when
the 73 Maintained entries that changed title count as not gone, and 2.4
(p=0.015) when 35 entries with no F: paths count as gone. A second
parser counted 19 and 144 gone, an odds ratio of 3.65. Master as of
early December 2026 stands in for the current release candidate, whose
tag I could not fetch.

The data cannot separate lost maintainers from lost users. The one
removal commit I read (EFS, 2026) cites an obsolete OS and the
maintenance burden together, so falling use may explain part of the gap.
I have not labelled removal reasons, some gone calls are probably
renames or moves, and the control is not matched by subsystem or age. I
did not run v4.0 to v6.0, so I have no timing from the Orphan tag to
removal.

1. Should an Orphan entry for a filesystem or storage driver prompt a
   question on the list about who uses it?
2. Would it help if an Orphan entry carried a review date, after which
   maintainers re-check it?
3. Of the removals you know, which followed lost users and which
   followed lost maintainers?

I ask for about 10 minutes of data, then discussion, for the Filesystems
& VFS and Storage tracks.
