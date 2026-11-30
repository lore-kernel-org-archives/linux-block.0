Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068780;
	b=HwxtBKhP5ay5lvzNYEf/9jF/vdOiTgjeG5SezY6mJlS5vz8E1/ZUwAOwMMNjSdwIIZ0N
	 O+EK0Ph1sIlROg9eQrYFrU1JmPHOp0vLcGwxfHSGaOdQ60UDduaiq2iSmiGINbQ7ZMtwk
	 EQtRrD4d5MrRWiy2DuhxlSjMI2YPnDoq2RBtces94hOhoBKU08oZoaXtwLP+Y1MBuYB9s
	 RlPNnp2yY0dEb9/WOfWCDOlZkKU1qpwMxDIVOlWEg2FRzYn1rBlCUvKqakJxDvAacTw/n
	 kPXb+bolIErZRS5ZwHCSr/LHYum6QGYHlcm/yOLaZF6HZPOeduRvOZ4crddguj13ElQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=ZgxkKbQuksRW4bq+HxqSTRsIVL8MfpbX/4nEAm1eXCw=;
	b=v0o88iWcp9qW4GvMlgSx5IOqFZRo2rbbGZYP4j7+wM5OzuyrL+b7FZ5KIUfOdNQK2ZiJ
	 68aVRCYTbrbGwQdpoOJ7jTCPhDIof27UNJoTKXt9F9YxG5kCQ9RvDXUeER3LN3KcwhJvz
	 ujdBprpcu6oFzrlUlJpHLwI5n+njraPM2oj5enQ8B20HSFfE7FbKOCYXVk1RwxOAIMWua
	 pJ6Ct1G84cxc5rhBcQE4gnkcaQcagseWYsk3rzfjE5hMotf6WG2TD3if8/adtni69igc7
	 EdYfczRQ9Igbk4BrV80PvBFpNQQx++mZB/vIBG7TfUal6SJIuejudlNiCgX4rfH6xxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=ik3yhCgV;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAA02606A32A
	for <linux-block@vger.kernel.org>; Mon, 30 Nov 2026 19:59:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAA02606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=ik3yhCgV
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55d30c054dfso106248191cf.0
        for <linux-block@vger.kernel.org>; Mon, 30 Nov 2026 11:59:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796068779; x=1796673579; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZgxkKbQuksRW4bq+HxqSTRsIVL8MfpbX/4nEAm1eXCw=;
        b=ik3yhCgVA3t9bY9VAfKag0UjqWRi72YHk/qB+SfuWNHSEO/DOU4yv/hCjYGMH65Xkg
         H7vp3cmcpxA0MO36D1ZS36gjAmSx3VOX9+QQGjVqrv09z+gb0Yvinp2wYICmveJVC95d
         tNeQfVefu6Tz0jqI52Xk55oahsUDPbVrqNRR4k1nN/Harf5i5gmLyd7gCNuIuatR72v7
         fCYrctzcXVfLDRnW9Zc1nmCbxOP7zuLCSZlcuWXEIDuakoTPjA6ZM+xtGTwQj5eOagCg
         MqmACyFhVzilgoGAmx5G1+e6/hz3Gn76cBXqVBcH32mMZTSo1Eyrsz6122mUdRJGmuV/
         HwZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796068779; x=1796673579;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZgxkKbQuksRW4bq+HxqSTRsIVL8MfpbX/4nEAm1eXCw=;
        b=p4M93HpF6rTTfwD27cnUHEYRaJyd+D4FkHzeRa3L5Eqw7+SHhaWR0Pt4yxjisSX4D8
         mgKNb5W6UaZDjxGCQQD6BTkn0PuZ5CvIHwpeaDyDKi07bXw309l2zcVR9J1XJw9FRnoz
         5PyaNx88Gp/1Ytll4wzceiIfopxh30JWIDtiRHrlJfYjF2rKYI+dGlPf7CwfGc/JjVbk
         sy0+AQGSroXX/VYC1SehaNZNF0oUpObFdaE7uKgY2VP/HTwufYwqlQ/VbPVrvKw3PD+U
         F61dtso+7xOt6fNCZCcILut9TwfNMpUn9jeXovKuILQlfhgodxpYQFbkr9tzxFSGetzs
         iQWg==
X-Forwarded-Encrypted: i=1; AL+hErG59UBk8c/3OdAdbJ3F1/cWaKEZ7IG3ppKWB5cS1UQLjWNt4//jjFT6r9ntR8qjFs4QvKpU6EketxkdQA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8Gl6atcQXVIYLSJsFeeQky4pizts8Yt+7H5wPXK/bw+SdkMOC5
	tjORdidG01ATJbwLqu2IrTTlIY3X6bg4/o1KcSPLwMO///dniye/yv4tXUuqbxuAkPI=
X-Gm-Gg: AZFdTZdfAYVEwH9t+wnPt1FuI0Wvwjf2O8Jq5/fzvC9yTRHne2oTZRN7MMxr78u5LFP
	pupc0vf9DRbLQ1tKcIeIQNsYwYs9CTPgPR+fKxdrc9vnOuxDn3E7gl9KKX5Xwdlrkwd9YEWaxnr
	d4KavKhf4/wNmYY83vwJgAD0j4rpaYLMKQkaIfYesuJO6dL+TsBJTOzy7iBy1m4XpCcgTYcuN7m
	ZDBpMrLP01RdwGF7QlDVIOJSvJLW8TrGNms+cr11/5y169HHw5Dno9Iiys/3LMqutaXtgeNXxb2
	rnl4JXBSYweQW5/RgaKlVFAumJ6HGFFgqSwLwScklcTCMEInOJVyZSKpZkkSMXlM60549lD7oAM
	1kUjqrz/S3ALHS4G5H81FHiTxXWetvM4EQJR03UMT+/rJKWxFj74d+zhO4WhbK4S/aHrErEKQmj
	oQg3297uB9QskzluYYxoGrfa+DN5HBT+OmplGh6IAvmhlL60Uy/yfpztKUUcxxa313cEgDgHO6Z
	eeOpayJ/lX87hafTdCvwuQnDPWU0q6ITjb0axmUS3dIyiBB0LEboQjDmRQiLnnliDj+zvD/4dfM
	kjmXwWhWjNGyCXDg0cPlD+flWnu6VV0mJhJmnjavMqNWWIGTwsWAWtsAw/Uv4foZl4fwbKCCvzo
	9jppSEtI=
X-Received: by 2002:a05:620a:a982:10b0:949:c532:c427 with SMTP id af79cd13be357-949c532c487mr4233863085a.10.1796068778834;
        Mon, 30 Nov 2026 11:59:38 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb3a646fsm2655922785a.22.2026.11.30.11.59.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:59:38 -0800 (PST)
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
Subject: Re: [PATCH 11/11] nodemask: add cpumask-style operation size
 bounds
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
In-Reply-To: <20261127230128.111933-12-ynorov@nvidia.com>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261127230128.111933-12-ynorov@nvidia.com>
Date: Mon, 30 Nov 2026 14:59:37 -0500
Message-Id: <179606877701.412063.14508847057119050581.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-27 18:01 -0500, Yury Norov wrote:
> Nodemasks have a compile-time capacity of MAX_NUMNODES, and
> nr_node_ids describes the runtime node ID usage.
> 
> Modern distros like Ubuntu default MAX_NUMNODES to 1024, while the
> actual number of nodes is typically smaller. All nodemask operations
> currently refer to the MAX_NUMNODES, which adds a substantial overhead
> on every traversing operation.
> 
> Simple switch to the runtime nr_node_ids might hurt users configuring
> their MAX_NUMNODES to reasonable small values because the runtime value
> breaks compile-time optimizations in the underlying bitmap API.
> 
> Thus, switch to using small_nodemask_bits, large_nodemask_bits, or
> the precise nr_node_ids, as appropriate.
> 
> Bloat-o-meter reports 1-8KB decrease of .text, depending on NR_CPUS
> and MAX_NUMNODES. With nr_node_ids == 2 and MAX_NUMNODES == 1024, basic
> operations like nodes_copy() are ~4x faster
> 
> Signed-off-by: Yury Norov <ynorov@nvidia.com>

This breaks cpuset.mems :

2 node host - {0,1}

echo 0-3:1/4 > cpuset.mems 
before: succeeds - result: {0}
now: ERANGE

echo 0-1:1/_ > cpuset.mems
before: succeeds - result: {0}
now: {0,1}

i think nodelist_parse probably still needs to use MAX_NUMNODES or the
cpuset code needs a change as well.

But this also has me concerned there are other non-obvious, silent
changes this patch produces.

-- 
~Gregory

