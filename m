Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897795;
	b=r5IcCjWP+6X0dmkI4/HV8G80KXdQi8mHtdPK8/edUGdcCfcu+cRlkeJ+c/xRjhFvfVa7
	 lfku/TwytjuN/o0369E2s8GzZwh3ZMDC3hfe/E87AbJA92S2tHbAJzznY7dTnk/5MfLDW
	 5+23BCTUn1lJlAgnhPKpF6umiaiAYPv67aXRDP2RABCNKyydt8u1dzeevbmG3yUoPvEwT
	 FGo6c1PwIKLrgnA43hFk0LdMW7FxW8dAExyK6fXa7U7m6V9XuidR1JZhfqwAzBTldgHl4
	 2E3YcDOmdVLZkP4BKCAzo8donRXGCYdIRt8+4kJQ7VcCuMJIxYggbVVMMgo6yVd/v+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=r7JJqKH1Jv04b6j8HPlozQuXJkzMab7hTLKBLti+3TQ=;
	b=4ewc1K0wKCXq960x0PbBF6ST9U0Oe8WarDRs0pAdqd8GTG5+0ME6wx7XXbDQLhNZv3Ej
	 OlgsC8LEA/Pj8t7LTOmi+aO0JDpaX/YA5K/j6dwWw1z+hom0RGTzMLCQjNeYAywWPzl37
	 +/cHX+Sp7tGQB4P2C6pbVVHsAH9q2dcfykI0Rw1GWoO5PMyFziLkmbX7QEPDmm8SnbrYo
	 9JrzfkmCglorNBGWTbLrBDDwBp0OzpFWLGt/ubohay+eNd9eynH321Gj13T0XEWf0+zYz
	 BrwU9PsHr86isWn1NPNy/NPMOKJmah3HJcxTcq0VgOST/NUk97gSeYEEDJQtyuIGqpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=YnHpQe+B;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D101A606A334
	for <linux-block@vger.kernel.org>; Tue, 22 Dec 2026 00:03:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D101A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=YnHpQe+B
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-952c36154ceso16914885a.0
        for <linux-block@vger.kernel.org>; Mon, 21 Dec 2026 16:03:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797897794; x=1798502594; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r7JJqKH1Jv04b6j8HPlozQuXJkzMab7hTLKBLti+3TQ=;
        b=YnHpQe+BlDa16qDU728XeP8wDFuu4h26EPfJsLCelcdb8HUPkirxFfSt9/LOaWEbgQ
         mmDlCcmCa1Q7KHyRAOPJegisddzEG9WLTN7TNYxylHe95Sj1IKaPK+bIlONx+T5ZyBFj
         eRm1aGabxE8Ym6yDGyzMPR95qMFX0qG7RMCpxBsWt0BBZu3N/bwYbGH0xlSsQzdktpUO
         qv5pOdTCPE3dhZnI/N1+OllPrtlZgx3bYweFAjvgedz0yQrvIJN8n8B1fQC0f6vV4lcu
         Ll69c0QfWlJOyF8S6C21n+hKnh7+2XfwasiC8udXSL3ZTjgGrl2WdJaFEQ2AqINxkLgs
         b+rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797897794; x=1798502594;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r7JJqKH1Jv04b6j8HPlozQuXJkzMab7hTLKBLti+3TQ=;
        b=GXXZ1vJCOZxWJk5U+udl1nk38s0npFlsk4tJ20/70PNZHAFtaZMsJV2jYJjA3l6f1c
         Oh63FsFNBu3RGOdzHHnLlc6JYxm0FDuuM8uYbp7WZCZLW1PNonk5FDV3AK1ox0nYE9aW
         Xv9hanj0+CrGXLdaHnQ2+jFB4/+N6thuo+Du2LGT2EvBQqOS/c1VT3t/misGcXwO+lTy
         J+f6r8lqlNIdwVZTsjpZL7p7pHiAErNOgLMFUlPSIf//QpH5rYjcWM9rnj3h05ZaTBtl
         sieFs5ghxrcu65SAimvL1XZZO+AtTbwTMMzBrGsxZFtHi8Gq3U8ohTMfa/ShT7mpdHab
         ZSlA==
X-Forwarded-Encrypted: i=1; AL+hErGvrWkYePeomYsy4wQCWRqHmHn+00ywUlI8ekBjhd9ji1Uv8lX6EllFMGcN2Qhu8Cw4qmjMOAp6QOPx/A==@vger.kernel.org
X-Gm-Message-State: AB4q+uGkz/F1QnFlb4AXNZuqnPnJoNPotYuOHHvn6x3kvu/LpHJG4hTu
	jmS85PWkvz7xGDg2Cyz9nE8jdc8V0mbgA/crqbqOam6stYSzN82Bw7zS/YNP9Jph5hk=
X-Gm-Gg: AZFdTZdiegbHOjWatIgNkrFul0bBGNxJd5AqnPBsN2q1WUn7ABz4mVK9/csOii5EUC2
	TggTBfKJ8/vgV4GOZ4c1u46WGt3FXEHCdRhrJOYs55KJnSqvsI42SazhEf/8DjonyCXn1EdQaeW
	zo/buWv3N3GU4FbfL7hIha3xneZerFcd3NYEoxdSduLYH1S6erU4vJ0lcXs/mTMwtnTrAbVej5N
	DPq1wBztzskdNzmzNicXknyWQ60WETmq0LkXvVdYABUHJnkL8JnV6yCUhjvNGxMXI7k0tYUSj9K
	w6j3bI6esO3PcRWVMJf9zAjym6ugdI8k5HT1881FaCKNcT7YEWz3By2UHcu3iBwtAUNvkIjb4rD
	seKg3Aklduv0oyP5gN53cDbUEtPxpj7NIdERzMATMQ8oLxTQTsTyJF90RvjTSg8aBpx5k1OMdyM
	rXSVtPiOWTK9ZCW35OulcGjeRe2bgD/KBywlZ802e/uVMAkGHShXae2kTblKLJeHgck4M+JdsEL
	mmEwTTJWPTWpNNYVInkoJcEGTMQtZpmMnxJPSaGRuFQH4aMyANh5lE+G7ZRZsqsqxwObVE4WW5t
	ObSP/K57964Wz+b5TvjtTCxzDQT7yYXJ7mVvrwjfjnDjASEJp4d83RSIHOPt9lhOA5+rGKQ5ZE0
	K9+alRMeUrX0co+kDlPLzQ9jPT2nJiQMF+r27K9eB9UwuR239Kdq2LA==
X-Received: by 2002:a05:620a:31a2:b0:949:68b6:db42 with SMTP id af79cd13be357-9562b3666d1mr34304385a.23.1797897793548;
        Mon, 21 Dec 2026 16:03:13 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f6b37sm666795285a.25.2026.12.21.16.03.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 16:03:12 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xfnLT-00000001i2e-3hyK;
	Mon, 21 Dec 2026 20:03:11 -0400
Date: Mon, 21 Dec 2026 20:03:11 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Summers, Stuart" <stuart.summers@intel.com>
Cc: "robin.murphy@arm.com" <robin.murphy@arm.com>,
	"helgaas@kernel.org" <helgaas@kernel.org>,
	"intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
	"iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	"Roper, Matthew D" <matthew.d.roper@intel.com>,
	"Brost, Matthew" <matthew.brost@intel.com>,
	"thomas.hellstrom@linux.intel.com" <thomas.hellstrom@linux.intel.com>,
	"leonro@nvidia.com" <leonro@nvidia.com>,
	"Tauro, Riana" <riana.tauro@intel.com>,
	"Yang, Fei" <fei.yang@intel.com>,
	"linux-mm@kvack.org" <linux-mm@kvack.org>,
	"m.szyprowski@samsung.com" <m.szyprowski@samsung.com>,
	"Vivi, Rodrigo" <rodrigo.vivi@intel.com>,
	"lukas@wunner.de" <lukas@wunner.de>,
	"linux-block@vger.kernel.org" <linux-block@vger.kernel.org>,
	"Teres Alexis, Alan Previn" <alan.previn.teres.alexis@intel.com>,
	"Vijay, Anoop C" <anoop.c.vijay@intel.com>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"logang@deltatee.com" <logang@deltatee.com>
Subject: Re: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
Message-ID: <20261222000311.GJ134039@ziepe.ca>
References: <20261217184021.GA2764435@bhelgaas>
 <779b828d-c590-41ec-a78a-54ffede87d05@arm.com>
 <75074c08e81176873d183c39aab3a3b014ecca58.camel@intel.com>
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
In-Reply-To: <75074c08e81176873d183c39aab3a3b014ecca58.camel@intel.com>

On Fri, Dec 18, 2026 at 06:11:48PM +0000, Summers, Stuart wrote:
> On Thu, 2026-12-17 at 20:33 +0000, Robin Murphy wrote:
> > On 2026-12-17 6:40 pm, Bjorn Helgaas wrote:
> > > [+cc other P2PDMA and DMA mapping folks]
> > 
> > Thanks Bjorn.
> > 
> > > On Wed, Dec 16, 2026 at 09:58:40PM +0000, Stuart Summers wrote:
> > > > PCI_P2PDMA_MAP_BUS_ADDR mappings use the provider's bus address
> > > > directly,
> > > > with no IOVA allocation or dma_capable() check. A client with a
> > > > DMA mask
> > > > narrower than the provider's BAR bus address is handed an address
> > > > it cannot
> > > > reach, and silently truncates it.
> > > > 
> > > > Return DMA_MAPPING_ERROR if the client can't support the address
> > > > width
> > > > requested.
> > 
> > The general principle seems sound, however I'm not sure what the
> > current 
> > expectations are WRT whether devices with significant DMA limitations
> > are expected to be supported for P2P at all...
> 
> Yeah I think generally this should be true. Our device is a bit
> unorthodox in that we have half of the device that supports 52-bit PA
> and the other half that supports only 46-bit PA. We have deployments
> planned to take advantage of both of these and we want to make sure
> larger addresses aren't going to the 46-bit capable half.

It is sad that people are still making narrow width PCI devices, but I
also think erroring out in the P2P subsystem makes sense vs passing an
unusable dma_addr_t back.

Also agree that PCI spec compliant switches have to forward the full
address without limitation, and spec compliant devices have to support
a full 64 bit address decode on their BARs. So it is only the
initiator that needs to be checked.

Jason
