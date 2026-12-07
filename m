Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665970;
	b=QOl1IdZ3G928XMZIrlGjMp1aebfgtrWjIf+ekEsIlo5oZXxqY4oQvCBbNbjEkfzcrgZ0
	 Kwnu1AzaOKeUc6sQY5nl1FLZuXRYk+V4frjdur/t9zT85xIR92hkSMXQfSZ7DOgw/mbRy
	 NzWsRZIMt4rJ11VKvr9Fohr8JNxtfcskLTsAacoFwjSbcD0pWfRw1PsalG2gHRWd5SR4s
	 SWMJOnlNWkIB4eRu+bqVM5ilf3RaIIHOXt0c/piGNulY7kYEboOfZ/WGmEaivS5nIkiuh
	 5Q081lEVkrp3rq5PA9OiMtT3ZbLhP+3Y+S7CPDzoAcOinq390mK5ZLqdX88i8uHm4Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=b9rU5jqV3C6woXgiNrXVyggmDFsmD5CA6cg5y+junJY=;
	b=DSeHQmYd0+UzCzPNCd15Ya9UKlDZUgG9B/Sh3bfpH68nZpNpIkFL1CVFbfS0Ozb9y/u7
	 Nh6TDSL4XSP3t48byXKglX8s7hwc22gepPPPc+JhwBLp6vVA2/gcUXrZSsZF/7rpjQ0M5
	 e+957EMV3Mx7PXvSG7dl+jDvZgfpjIRfD0N3B/BVPaPzJRDqHe4rKU5zGa9vZboD7d+o3
	 leI7S+FJuLkppP+y4ncAEdvnHNI23kL0AF1OobDjzXslh/MRBkNuxi17gthl2tTQY2YtJ
	 fEawQnk2dWh/zM+n2Biuf7Lc3K9s1UjEhkx/1ZnCKLKee4zxKNBB/Y1NrtKEnztZk8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=p9VUnAVy;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22144606A32F
	for <linux-block@vger.kernel.org>; Mon,  7 Dec 2026 17:52:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22144606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=p9VUnAVy
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5364042eecfso43998601cf.2
        for <linux-block@vger.kernel.org>; Mon, 07 Dec 2026 09:52:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796665969; x=1797270769; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=b9rU5jqV3C6woXgiNrXVyggmDFsmD5CA6cg5y+junJY=;
        b=p9VUnAVycp+UIVFA6PHX4p/efL9mcfTG6y4N+Qw9DgubUDzsRT01Xv2i64d+qhYTZ3
         JFioEOZzg0gvR8KvP98zWh9EDfcNbp2+RQEc33A6PmRaFyxCvQXUPhtqMun6b//3Bq7E
         f1dLpMm4OliLE6V8n5253RroTgbXPLsHHZHvw5h4DROLE/x7t2bybw/FmarW6SGaXVMw
         Z5g7s7Wr3QlanB+69O77dpm+sYOD0SHGqQgbizZN8e1451J0JHGnx6q5mf8CmIlmgnZd
         +iC4G9KTZKc//sdZlz6sE5hNWYoi9QvBhQ70pnmaT+pZ9i/+e7BMjXpuvWiS8pO7DtS8
         RnkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665969; x=1797270769;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b9rU5jqV3C6woXgiNrXVyggmDFsmD5CA6cg5y+junJY=;
        b=ABz6lwnHe/Z16YTwribYTiG9ewK8c9tSNuGCXdhOTbTllaeA+RwHSyk/mlibH3XFSA
         VMo8weDfuZtw7PYGwryNFM+l9XbUpq9amTaFF7+hniVnhV6l/ROeX1irkx8IDbd8syDH
         Zu6B9r8i9AdRWYrp2caTAiag/EsLVTWRm5+0xLCyIJVunqPhgi6660nZCF/m/IE7ZaCC
         DKsdwviTHpnXBsau1bTvPPeLL0pqdmbvebuw2J8FLGlstLbqWp/RULNqt8NbrhCbDWHF
         Qq9rD1c5aTjnmlgT3paD7MwODJ0p2YO8Hm69rsK0iJDc/ZFZ/syJc4a1zd5H0i2xafi7
         2+mA==
X-Forwarded-Encrypted: i=1; AL+hErHg8OJB8Zk8TO+C7NKCLAO4NMeejMP8eMpn5WHmpYQ8g/fd5CvKLDj/0fhRE8g8dakfZufyV9+eDbSzVw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/WeXMLTkvbf9103AOaC9du3VWY83/CZCK+nEjvjPW/69NlZdFj
	Q3x9HaTrVKGzC4z4F9K2vL3G+XrvUaF/DfRXaGHl3sapGaVbuPgqdWhPlYVkFidzc50=
X-Gm-Gg: AZFdTZfcDtj6DQ2FMjAZGLBYlgy7yzJ0D/ZZscxiTK1L/PdEZePMkHyK+QwfY3CMOpo
	fSRJ03QiMC0jNnBsPD667WjX5dwh2ehaKtU134TpjFq7pdo3keSO9aT9srf4PUnZj251K22jVni
	Igaq1IPRe19qh1o9QvPPsEKn3IQJJI1P00jVkBnloTCQYGLRUmJdaxFQmqK1vsT2aJBBR25QbrR
	NjvGi54/qN/0rF/8dazvRvYagEuhg1CawO/4PXZbBorkjC3uxv3zwkC0IVEqhwjcgMgPYCltdh/
	rqa8S3h1iUgdj9gaE62LSf7eAvH5c8xGgXEwxsA9A6gegQefIIPpsaCD3GDFiE/x+cOlvGPoG/M
	FERxmlsUgljqyIgP8BlAkWU15jK/btuhmDSct+WUdq9JkCgiIp3jGo4TjVo2PajzDMNsn1zMVAA
	Ji09I+OcaHgZKO0mBZ0ClQYLmTLKchiJBGadnIBa85oTUnrfltHypmo4m6VSrh0x6GEHaD5I924
	4Rr9lfO3iREIN4DmKJkszvX0kb0EjPYBYia97XTYD2t646yX3U9xmxT0Bc/RmGxe0CpCi0h6SCJ
	+hr5iYGsr0BceQy2BF1EfHufwspRdTjKXTG+RglOLINwMDIjnuEYBRaPbKcJbsWWf0ZrYU3jfnR
	PePJzJwA=
X-Received: by 2002:a05:622a:4d3:b0:535:a5f7:d586 with SMTP id d75a77b69052e-55e38d7d996mr152829651cf.64.1796665968307;
        Mon, 07 Dec 2026 09:52:48 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05a93b2sm93587736d6.38.2026.12.07.09.52.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:52:47 -0800 (PST)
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
Subject: Re: [PATCH 05/11] mm: switch to runtime nodemask length
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Yury Norov <ynorov@nvidia.com>
Cc: linux-kernel@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>, 
 linux-mm@kvack.org, Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
 David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Johannes Weiner <hannes@cmpxchg.org>, Kairui Song <kasong@tencent.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
 Jens Axboe <axboe@kernel.dk>, Peter Zijlstra <peterz@infradead.org>, 
 Mel Gorman <mgorman@suse.de>, Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 linux-mips@vger.kernel.org, linux-acpi@vger.kernel.org, 
 linux-block@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 "Liam R. Howlett" <liam@infradead.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
 Linus Torvalds <torvalds@linux-foundation.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Yury Norov <yury.norov@gmail.com>
In-Reply-To: <20261127230128.111933-6-ynorov@nvidia.com>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261127230128.111933-6-ynorov@nvidia.com>
Date: Mon, 07 Dec 2026 12:52:46 -0500
Message-Id: <179666596673.2841792.5088745516095122436.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-27 18:01 -0500, Yury Norov wrote:
> In preparation for switching nodemask API to runtime nr_node_ids,
> update the boundary checking conditions.
> 
> Signed-off-by: Yury Norov <ynorov@nvidia.com>

Acked-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory

