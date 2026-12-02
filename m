Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796232541;
	b=2KPkq0uBFy+shZ97fZmZcwWSWsQ2ykxhSDjJLOpgY9oXLkK1zDeMvhWs/OWTWIdc5gP7
	 M2NXzI+Ax0M7dQfTgkMKDXUgyx+Fm45P+G8e5aPMPqNrh/Q0/BVs6b1hOxWgWCQIRGe5T
	 RtKOEiNp009X8PnL0zacpGTV2a8eTaJkyrwJpZPOffTB8tr/9MauSVGAs+ayQnD4aXp1P
	 6uD8YvpPimtlwq3ngi4FiacAI2FxWoZ7S1rH8YoJ7v7XiNoKuEiP3CQfd66wFXEv04GLU
	 ly6EIDxnQAOTb3MoKbjuKGcmlRafoKLFwtQhDfSE2BEyDeHYRghI6AUdVDo9rTYXBBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=yZSoTVHN/Pi1Ab+vqq+A8ChSxn9Jqwmgx3qN8Pp8pZM=;
	b=oiENuAx3DKnVlhoCQO5fWxmCEj4MntQc2B5qBHVzgfUtwLbzs7GWEgoz6xxUixlzWfr/
	 17a6FfsQynobbsTDhoCT9ZI2r6FBAVPk7XhAH7w4rvVCe51af9glcDhj/fL4mEU5XYXAs
	 ngM0Mr6VXly058oNZa7ewmFuhLPB9YY8Q7Z5mrFCR2x0AbgyatS0rZT7xgoCHEb+rxCn0
	 KPE97v3UdINl6coMocTo8GoUtMEdxjepDLiQtLwZ8D3i1A3hsGoqyfvNIU0Wf2A5ZfHGZ
	 GqfQFLYTdAM9aP5HdkGkTOAldFVIwJEYkfMAUO+m9VOwifXLJ/UOykN6AE9iZedESAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lZe+Z9Qr;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE5F9606A32D
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 17:29:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE5F9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lZe+Z9Qr
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso135947915e9.1
        for <linux-block@vger.kernel.org>; Wed, 02 Dec 2026 09:29:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796232539; x=1796837339; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yZSoTVHN/Pi1Ab+vqq+A8ChSxn9Jqwmgx3qN8Pp8pZM=;
        b=lZe+Z9QrfWMHDz2WR08hVnH7JqNFQBSaVWmKMhfJhsKIklw8TzYpI0MNSM52p2OkGr
         vjUgqybW9YTWiNtb1+K3F1002QiZuNRUrWv/wxwg+0t9D7ojQSgvHrZh8Cz/OVPu6mNf
         QPFM0YhEuHljGo3GOjOKGlTn/r66k61qFDzm75mDOZEUy5MX8xbHxHM71NEpBbM6jbv8
         Vn73VUrG4mh0khOSqTSFyArRDrrncN8vPBJRqV5w53eB2ME0dL/xUbDlyMpDyLdGajcS
         FBNUghLtxXCIgyPBlSFzPBsqmLpBZyyxl2HuZrrM6+H715WH3OP6M6RS02YJE52LMH2h
         jZXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796232539; x=1796837339;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yZSoTVHN/Pi1Ab+vqq+A8ChSxn9Jqwmgx3qN8Pp8pZM=;
        b=o0HivyeX+qO9oHySyfT9b5DQTJVi+nwSEEYnTGfZzrOWo1hA1qYqktmboFRw+XMSvs
         0i+nzrimFl6k92MnwoPF7DEp6pS2dPtyVtakXmBI+ralcJnMdAQuBt1dc1LLpr5ip+Te
         VwT8NmL0Dd/in12xPfY2IdtpSdEdYooyP6DicalnVVJDACtZsWb0XRcyuowxXkvz6rul
         SBszpCaGTX94HeEkoIZKn5xDpzfZBehyhWfIgDxY1MyzG3WKeP5C8HbCx9NE8wMy+yRX
         n4OglbNN4IMDfUXb0KfsVCedDhbNI9V3dmXgtY5AJjRAzqRYqjBKvM13bpzjjeWpO9DL
         qsAw==
X-Forwarded-Encrypted: i=1; AL+hErEKzMpq5Rqs6gNVKdqsUeWkQ7xABIiDBAiu5rPtKTxCJ7W9bhhpgwgy3kQekHcNC4FCbHVLWL8hDWXX5A==@vger.kernel.org
X-Gm-Message-State: APuU4Z+1tY0SvnQOT9ydeHtg7/Z5OEBSdn/4h+hi3CHaaLl2fAfY9KGq
	4Y5CWPV8u7g/PSVH7kKFQI/peHj6+80Pbbz5G7q4k5UwtZGwRlxBADml
X-Gm-Gg: AZFdTZe6RHLzSUFBbsX6rM8oJul8+w6wsrX60nUeMGaB4qzcp6zjTOaockzTL84yPrq
	6VcuJpHXz+kmybdGbFYK6GhR2XkVvhUXLTxpGfUKKO3ehvuIux44iC4QxW7Frg7TW+f7xj3WIbX
	E9eXUP1Srg180OK4+EhpT3iX3xBCBoG7hVqKiaBDtSJJb3M1usjMwxhkqk/v35unov/WAd990Tm
	pA4Gs7qpEB8a20LWBSWavUvpRCLXAPyprX6HjQxhcHDxg8r1JNEj1We6TBBtTc03ozBMtT78VeC
	lLrcDvtgbQFPT6Vg5Lhap5QU80e7n+vZ5l1Z2dyo0XSkRhPvAus/Ju8adixtXf2UVMEaTJHaAeP
	L1xJEeBCgVikWtFQOglZhL6dqDKlT3Fr+CWUccYqs8FZDkPN4W1UE7L1Qapf6TA5tXUPrKWYXkc
	0zsausnkyZp8v7Jt2saVcT5BxVCuK8/0LtX1ErGZEsb9F4piicGJRKFTKCaDZofVCaBaPJlW1zH
	XPdm5SuWmixuCSnRvkuwLVXLXM+dAnjArXUtLW1ecMSLW0uB5r7LyLlLe5krAkskA0KODz8dMbC
	uda1PhntPoeE71mt0YNwMl+zYXTzCVSFiujIgCe2Guk/Djj6VHFrCQBRvsQOTlT6
X-Received: by 2002:a05:600c:1389:b0:4bb:6519:477e with SMTP id 5b1f17b1804b1-4bb88813b35mr834255755e9.17.1796232538885;
        Wed, 02 Dec 2026 09:28:58 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a30absm1882605e9.10.2026.12.02.09.28.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:28:58 -0800 (PST)
Date: Wed, 2 Dec 2026 17:28:52 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: James Houghton <jthoughton@google.com>, Andrew Morton
 <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, Arnd
 Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo
 Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, Jens
 Axboe <axboe@kernel.dk>, David Hildenbrand <david@kernel.org>, Thomas
 Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
 <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert
 Ou <aou@eecs.berkeley.edu>, Madhavan Srinivasan <maddy@linux.ibm.com>,
 Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, Dinh
 Nguyen <dinguyen@kernel.org>, Simon Schuster
 <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard
 Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 KP Singh <kpsingh@kernel.org>, Matt Bobrowski <matt@bobrowski.net>, Peter
 Zijlstra <peterz@infradead.org>, Arnaldo Carvalho de Melo
 <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, linux-mm@kvack.org, linux-arch@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org,
 linux-btrfs@vger.kernel.org, bpf@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org,
 linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
 kvm@vger.kernel.org, io-uring@vger.kernel.org
Subject: Re: [PATCH v2 07/12] tracing: Don't read user memory without an mm
Message-ID: <20261202172852.4b1c5227@pumpkin>
In-Reply-To: <20261202083259.6a20484c@gandalf.local.home>
References: <20261202023920.595207-1-jthoughton@google.com>
	<20261202023920.595207-8-jthoughton@google.com>
	<20261202083259.6a20484c@gandalf.local.home>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 2 Dec 2026 08:32:59 -0500
Steven Rostedt <rostedt@goodmis.org> wrote:

> On Wed,  2 Dec 2026 02:39:14 +0000
> James Houghton <jthoughton@google.com> wrote:
> 
> >  #ifdef CONFIG_ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE
> > -		if ((unsigned long)str_val < TASK_SIZE)
> > -			ret = strncpy_from_user_nofault(str_field, (const void __user *)str_val, STR_VAR_LEN_MAX);
> > -		else
> > +		if ((unsigned long)str_val < TASK_SIZE) {
> > +			/*
> > +			 * Synthetic events may fire in any context, including
> > +			 * kernel threads, which have no user memory to read.
> > +			 */
> > +			if (unlikely(!current->mm))
> > +				ret = -EFAULT;
> > +			else
> > +				ret = strncpy_from_user_nofault(str_field,
> > +						(const void __user *)str_val,
> > +						STR_VAR_LEN_MAX);
> > +		} else
> >  #endif  
> 
> Instead of adding all these crazy checks, and then we need to play
> whack-a-mole when we add a new one that triggers the warning, can't you add
> a helper function for this?
> 
> 	strncpy_from_user_trace_nofault()?
> 
> Where it can be used by places that do not care if there's an current->mm or not.
> 
> If you are reading user space for tracing purposes, it may be done from a
> kernel thread too, and that's not a bug. It should simply return -EFAULT.

Is there anywhere where it is valid to call strncpy_from_user_nofault()
when current->mm is NULL?
So the check could be moved inside.
Unlike access_ok() (and friends) this is a slow function and no one will
notice the extra check.

Thinks more...

I'd also have thought that kernel threads won't have anything mapped for
user addresses, so the access will fault, the fault handler will see the
flag that 'nofault' sets (or itself check current->mm) and return -EFAULT
instead of trying to fault-in the missing page.
So the extra check only affects threads that have mapped user addresses but
don't have current->mm.

David

> 
> -- Steve
> 

