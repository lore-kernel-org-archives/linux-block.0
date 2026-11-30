Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796066293;
	b=qZ6wAwGet84jK3i6y771Vzflevx66SAdJlXJ7CzShhShzWgU1AcGOJ2nrfoxw8m5bLLQ
	 1S7eHM6PpFHL/pINEvZal0lYyL4aGBsqSxxEx9EgeJg1XcAHHv311FyJvAZc4KwwrSjC3
	 Eh2T+ZwK0vNOBM2X8/WlBQbRB+W5r1w99PNS0qY+vqgIDJsslLC+kE5ZYNjcZmLQLxrcA
	 mPzGa5ZXHcgr1SUZHck8NmSpOSfKdhU2fY25syEpSklktXgn2mhnmLOQVJ2iUopORxuPM
	 mSRM6DW9MoE1o+qvC3fbVaC3Z8sh/4IotI+i8TTYGwe1W2BzOdSkO57neQou92iEBpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796066293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=e0jMNnS2iXl0w9BU16JEmjAAAZM73DmVU0PBiZOx3c4=;
	b=TJnETZdkVRKPyMYW0lGZQsDjzEpeVlNDDXqBOn5Lgm4X6Bv2FA2nSFL0X7X0u9g4cC3a
	 ovt6XaxAJJWdxr/tQXsGN0r7U0cvkI2z43WqRlXepAMyegpcS17uyL9eDmHw+gpvZXyqV
	 VYrElwRF+rD4z1/LmuBT5B+6L6jntB9UZdzbBQ/3zAmnivnxsLoK64DHtPJyNUTDVzhof
	 ypaA3AeMRb679VPPg8jLneeGWpr+Dk/Dzw6WgtkBqNKkDMP7A2oqhifxAHC6LxoKaEMxb
	 Z546GDE5l4g4Uzakr+neDMMlONOZgSp0hpcEHXXmvez11kMNp8n7gdWU5B0aeDqNJLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=urQoJ4gq;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8636C606A334
	for <linux-block@vger.kernel.org>; Mon, 30 Nov 2026 19:18:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8636C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=urQoJ4gq
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-862b9c2e78aso5893585a34.2
        for <linux-block@vger.kernel.org>; Mon, 30 Nov 2026 11:18:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796066292; x=1796671092; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=e0jMNnS2iXl0w9BU16JEmjAAAZM73DmVU0PBiZOx3c4=;
        b=urQoJ4gqhD63nOmumzC/OciKJSOynvG3kPFnEPWsJaBBm2vTwN92Qu3SQzpCSMGeAj
         LWPS4FkF7I1wIazKdejwj6cCFffSIaxe3Q9IcKq5rWezPKu1xULesjAZdFywTnQx9s+f
         LQeyUmYVH28GkmbogKkuu7dSXOLPUQbxc+O8PYoplt3Iuy7BqnwOyL51+I1xdCxs6sDZ
         06ikKDp4TvBVY2HxAjc+Q/0bq2WU9XHXFVD7+czsGjkGBNJpMvtFaswjCNbpvbsah+bv
         GffedDXG/fKK+2jM5bGhnYPEw7yIXTO+GFYX9Yy4JWG45d7+CnFTMe3wJN9z8awo5Hsc
         PKHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796066292; x=1796671092;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e0jMNnS2iXl0w9BU16JEmjAAAZM73DmVU0PBiZOx3c4=;
        b=JqaHb6kRKrLjPbPq3FQXvMXMXX1F/MfgDn96gPiKmDfgF9LaPlgm9+2OEH64XNNdCw
         j7ETM1GPSHFbioUlDDP5RJnMAjiOr7f0uEMLd2U7UIZ2ySP0x617XQrZJURutk79TDI8
         HmOFPKlL56B3OCkf5h3JkIqrILsgCaD6TqeybZIoDZDKQcXgovct3aKsGM7/JWMA4BuL
         1n7cEJAlMm4g5N2lZn82pNNiiE1Z6dgeV8b7jgRZWzzQooFBDdHKwAUNJ+N/Cpd8cif/
         IvtgCVhimKrHtylETngQ2waK0KTlRIvNBg0pVLvnmHsWpYfrMd8lYHPQQJ378KAS+qiP
         0C+Q==
X-Forwarded-Encrypted: i=1; AL+hErESwG+PhGkHqTTQS9QF2b+AjagsaiJ32av3V0cPDf2odaiXHINSNBjuxA3RxTfs8VefhWO8PTOy7/P+bw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9A3IlcdzeVXxtwQdb7yemzQbk/K6dyBNnrIPL7VMaPUTcPzp2+
	DGELAqcn+UVbKapY1jl8uzIDq719HKzmJdCRiRcqan9dUQovMEOiP9El
X-Gm-Gg: AZFdTZedyPyeBWPY+w8iwtaK8yHAP3YHIukrpDSst6V62wwC1S7rkn3fXqLNty0XNau
	qtV1vata6sqEaYczK8OWneg5JIz/+ff2CvQEmRqr+CcY0eb8gslUVsh8gVhQcU5apR5C3LXlxM9
	b6TmlXqpeTbiK3JT/5f0cMbEuOAwPjSc9BtoiFnCOaBH+Dgm9I17sVHLr7mM6qBTtCkjirjAQhv
	++VKvJgG7QOugV13iSynMjyK0oli20LaY1b9FIimG58WCO5DtTeNeF5b+O8Cd8+kvSnTHgjn3V/
	zOhE3iyfT9unHeoS8U80ep7PsjSB5HQ5ruZj5WkIgn+e3lbQTAHGv7MtVtxjQ92vF0bs+KJkJmj
	a+1gnAKmYdSPK1UZGV7hT+/p8Haiw0nYqB/VkHE2mBoekdRoUwybzhal+8Od1qZEn24OrH+lcly
	zPEOKNgYplt9MPF9HFhVG21khn/z9QXbb9gFn4w1WeJNBPOWn5iyeuQtHSIK9aIh4SMieK9mnee
	yk/TCgn92ptRlbyyQ0dG7uXAmdIFUM0PEAHXiqAXfwpkk0TDOezcwytLBH1TZjID1xi/1PNWlL/
	K+hTPa8MJwLhxCFpewLwCgLAJFESnsYVCoua8TdHLctoWjCjdrZcMb1v1WDDrJKjiNqJMBCbmiQ
	hSCLp
X-Received: by 2002:a05:6830:82f6:b0:862:bc33:da95 with SMTP id 46e09a7af769-86315995c28mr35880490a34.20.1796066292301;
        Mon, 30 Nov 2026 11:18:12 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:a::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86316910337sm23287210a34.23.2026.11.30.11.18.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:18:11 -0800 (PST)
Date: Mon, 30 Nov 2026 11:18:11 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Yury Norov <ynorov@nvidia.com>, linux-kernel@vger.kernel.org, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
	David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, 
	Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Johannes Weiner <hannes@cmpxchg.org>, Kairui Song <kasong@tencent.com>, 
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Len Brown <lenb@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
	Peter Zijlstra <peterz@infradead.org>, Mel Gorman <mgorman@suse.de>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-mips@vger.kernel.org, linux-acpi@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	"Liam R. Howlett" <liam@infradead.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Linus Torvalds <torvalds@linux-foundation.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, Mike Rapoport <rppt@kernel.org>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, Wei Xu <weixugc@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Yury Norov <yury.norov@gmail.com>
Subject: Re: [PATCH 00/11] nodemask: switch to runtime nr_node_ids
Message-ID: <aw3LaAMBnwKKz_Um@devbig011.atn3.facebook.com>
Mail-Followup-To: Yury Norov <ynorov@nvidia.com>, 
	linux-kernel@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	Rasmus Villemoes <linux@rasmusvillemoes.dk>, David Hildenbrand <david@kernel.org>, 
	Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, Rakie Kim <rakie.kim@sk.com>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Muchun Song <muchun.song@linux.dev>, 
	Oscar Salvador <osalvador@suse.de>, Johannes Weiner <hannes@cmpxchg.org>, 
	Kairui Song <kasong@tencent.com>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
	Peter Zijlstra <peterz@infradead.org>, Mel Gorman <mgorman@suse.de>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-mips@vger.kernel.org, linux-acpi@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	"Liam R. Howlett" <liam@infradead.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Linus Torvalds <torvalds@linux-foundation.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, Mike Rapoport <rppt@kernel.org>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, Wei Xu <weixugc@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Yury Norov <yury.norov@gmail.com>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <aw2hQb-p5emr8fmo@devbig011.atn3.facebook.com>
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
In-Reply-To: <aw2hQb-p5emr8fmo@devbig011.atn3.facebook.com>

On Mon, Nov 30, 2026 at 08:48:24AM -0800, Joshua Hahn wrote:
> On Fri, Nov 27, 2026 at 06:01:17PM -0500, Yury Norov wrote:
> > Nodemasks have a compile-time capacity of MAX_NUMNODES, and
> > nr_node_ids describes the runtime node ID usage.
> > 
> > Modern distros, like my Ubuntu, default MAX_NUMNODES to 1024, while the
> > actual number of nodes is typically smaller. All nodemask functions
> > currently refer to the MAX_NUMNODES, which adds a substantial overhead
> > on every traversing operation.
> > 
> > This series switches the kernel to runtime length of nodemasks, which
> > also saves up to 8K of .text for minimal config, and accelerates basic
> > nodemask operations ~4x if MAX_NUMNODES == 1024 and nr_node_ids == 2.
> 
> Hi Yury,
> 
> Thanks for the series. I think it looks good and a 4x speedup on the
> nodemask operations is pretty awesome. I had a question that was a bit
> orthogonal to this series, I wanted your opinion on right-sizing
> MAX_NUMNODES.
> 
> Something that's been bugging me is how much memory is wasted by
> statically allocating MAX_NUMNODES sized arrays, e.g:
> 
> - mm/page_alloc.c: node_load[MAX_NUMNODES]
> - mm/mempolicy.c: preferred_node_policy[MAX_NUMNODES]
> - mm/hugetlb_cma.c: hugetlb_cma[MAX_NUMNODES]
>                     hugetlb_cma_size_in_node[MAX_NUMNODES]
> 		    hugetlb_cma_percent_in_node[MAX_NUMNODES]
> ... etc ...
> 
> In addition to the script to build the configs to match the local
> configs... I was wondering if you've thought about this side of the
> problem too. To be honest I'm not sure if there is much we can do, but
> I thought I would just bring it up : -)

On reflecting on this over lunch...

I did a quick check and it turns out that the static overhead associated
with wastage coming from MAX_NUMNODES >> nr_node_ids isn't really that
big. I do believe the real cost comes in the nodemask iterations, which
you handle here.

Sorry for the noise, I should have checked before commenting!

> Thanks, Yury. As for the series I agree with Lorenzo, I think some
> additional context for the cover letter would help me think about these
> changes.
> 
> Have a great day!
> Joshua
> 
> > Yury Norov (11):
> >   nodemask: add 'small' and 'large' compile-time sizes
> >   nodemask: pass nodemask length to node search functions
> >   mm/mempolicy: reject migrate_pages source IDs beyond nr_node_ids
> >   mm/mempolicy: preserve full-width userspace nodemasks
> >   mm: switch to runtime nodemask length
> >   MIPS: IP27: switch nmi_dump to runtime nodemask length
> >   ACPI: NUMA: switch acpi_map_pxm_to_node to runtime nodemask length
> >   mtip32xx: switch next_online_node() to runtime nodemask length
> >   nodemask: add nodes_copy_and_extend()
> >   sched/numa: bound cpuset trace masks by nr_node_ids
> >   nodemask: add cpumask-style operation size bounds
> > 
> >  arch/mips/sgi-ip27/ip27-nmi.c     |   2 +-
> >  drivers/acpi/numa/srat.c          |   2 +-
> >  drivers/block/mtip32xx/mtip32xx.c |   2 +-
> >  include/linux/nodemask.h          | 122 +++++++++++++++++++-----------
> >  include/trace/events/sched.h      |   7 +-
> >  mm/hugetlb_internal.h             |   2 +-
> >  mm/mempolicy.c                    |  55 +++++++++-----
> >  mm/mmzone.c                       |   2 +-
> >  mm/vmscan.c                       |   2 +-
> >  9 files changed, 123 insertions(+), 73 deletions(-)
> > 
> > -- 
> > 2.53.0
> > 
> > 
