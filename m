Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025807;
	b=wr2eeJDXWduVtyNVOKqUGvK3dRtE2CpB82iu1JJU91bmNAMLFohSMeSyz6FnO9zb10WZ
	 CJ0QNhIe85Tw0KGbPcN1vaRDSx6NOB4aOpb84iaVfgY+wxcL0ts1/z9JRBnc0wPiKcBN4
	 ABQWBXxQ1V1ISXgd82f4motCRAdp+cUovgtCsiVyTlCPYoaDeRcuqIorUqfN7Mi/Zjejo
	 yKvk1DxB2ou2EKCMrvrEg3u2fOmE+7R6oKq92+6t0LDv84m5Iht6Jn94+sxrwVejX5Vhd
	 ogpRBz0CRx0HqKj/fnlZ8aY+fxuX/uWxDUVvwd7ZL+IimVk4ucFwvKWgY8Yv8rXOUSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025807;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ZsWzXSauuFDV4ObWRs3ZmJ8AsTJ8hWdp6o8OQxxvtds=;
	b=aYmhToXYdpZHuwmMBECdonWon8NvkN4nXm7qM2SqdYRvc3nrTtCEbyfZ9ir5433l7yKc
	 Vh5I4tTSrx3jx44fQ19HN2eEwNlapUS9aIOgrAsPMFvAaB7LXHt9phn1aajZobyoasImg
	 OGulz9mAajqiuLl4xMD4fMuEHgTcYgw8gBEHajdlIDQOEQABEZLPcuB1fC+2SAwT9Z1Fj
	 BGJMyxYdZKnaZQrfc94rEXahVOV7PYfQb2fjZQAsMuOs/cnfIl+zEHbS+/EgnJRaK7KhV
	 WBU/AnUfJOeinF13fQWES7P8t328J2MlizRmJmp9t9oUubQVjbHpIFVrQ6ZMxEnd+BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KdRi6xou;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7555F606A31A
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 21:50:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7555F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KdRi6xou
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797025808; x=1828561808;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=ZsWzXSauuFDV4ObWRs3ZmJ8AsTJ8hWdp6o8OQxxvtds=;
  b=KdRi6xouevheq+4ZI0RIbBeb8DRfYy4X/bunIeQKZxmIRRD1nblbSFZE
   j/ZDH3ofl0sVD1+dxigwCF/4kNDtVCvnMB6Xkma9xMgZmsdjIhdYC8kRe
   KvMY4AqsukQQOuFiRLjAOIA0pKVVw8GXLdgKl1Bq0Bz5WT05WS54DRBRD
   wC7LFWcDvj2wE+ALoaTFvO3obCpxNbC6MKhkSshPnIQJU5bYWIdeVsg5i
   z/mM/hN/MGZG0lDz2/lx8l1I0xY6czeG0MB78jhGPxbGxNCMoqYI9DIwU
   PMzbpirGkXM/Je9vEsYXwQBs17PJX1RDa4gkydHEkGY344/eUMJ8RKv/7
   A==;
X-CSE-ConnectionGUID: gU2uz5r3Q2yzrDiPDNae7w==
X-CSE-MsgGUID: ny4JSIN9TeeeWbEnCa7bxA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5979981"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="5979981"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 13:50:07 -0800
X-CSE-ConnectionGUID: 9n/cP+OzS5WOGDdops6W8A==
X-CSE-MsgGUID: WMCJ5lkhQaKv9aeI5YaXMA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15775519"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa004.jf.intel.com with ESMTP; 11 Dec 2026 13:50:06 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xc8V9-00000000BHn-1foJ;
	Fri, 11 Dec 2026 21:50:03 +0000
Date: Sat, 12 Dec 2026 05:49:05 +0800
From: kernel test robot <lkp@intel.com>
To: Forest Huang <foresthhys@163.com>, Jens Axboe <axboe@kernel.dk>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	Christoph Hellwig <hch@infradead.org>, linux-block@vger.kernel.org
Subject: Re: [PATCH v2] block: validate discard_max_bytes in
 blk_validate_limits
Message-ID: <20261212054058.nNAdwtGV-lkp@intel.com>
References: <179700275471.1310084.7313570491056635418@163.com>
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
In-Reply-To: <179700275471.1310084.7313570491056635418@163.com>

Hi Forest,

kernel test robot noticed the following build errors:

[auto build test ERROR on axboe/for-next]
[also build test ERROR on linus/master v7.4-rc6 next-20261211]
[cannot apply to hch-configfs/for-next]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Forest-Huang/block-validate-discard_max_bytes-in-blk_validate_limits/20261211-232554
base:   https://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux.git for-next
patch link:    https://lore.kernel.org/r/179700275471.1310084.7313570491056635418%40163.com
patch subject: [PATCH v2] block: validate discard_max_bytes in blk_validate_limits
config: hexagon-allnoconfig (https://download.01.org/0day-ci/archive/20261212/20261212054058.nNAdwtGV-lkp@intel.com/config)
compiler: clang version 19.1.7 (https://github.com/llvm/llvm-project cd708029e0b2869e80abe31ddb175f7c35361f90)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212054058.nNAdwtGV-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261212054058.nNAdwtGV-lkp@intel.com/

All errors (new ones prefixed by >>):

>> ld.lld: error: undefined symbol: __hexagon_umoddi3
   >>> referenced by blk-settings.c
   >>>               block/blk-settings.o:(blk_validate_limits) in archive vmlinux.a
   >>> referenced by blk-settings.c
   >>>               block/blk-settings.o:(blk_validate_limits) in archive vmlinux.a
   >>> did you mean: __hexagon_umodsi3
   >>> defined in: vmlinux.a(arch/hexagon/lib/umodsi3.o)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
