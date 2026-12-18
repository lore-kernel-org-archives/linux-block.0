Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602442;
	b=2uTJhlgMwQCj5CX4rE3ZgOnmGGfSMCc9iuAA4c2JKatKEmW29Aea4mobbiDP9Uk5voIv
	 K5jIgqJVa0dFq1zyxCkB2pHUAARoWqvIMYRdtPiX7+f+F230ZquolcZZ5Fev0hKG9KNix
	 v3Yr9Sf8q8OhiNy4VFJ3Ofmd4apoRK0XQgxB68WwtmUuIdWyjREDYagJDf+KbNM3wY8PQ
	 Ag5HLcDolrq+A+DJdrIFEzxe+AaoveB9AOnuU4qcaYxVsp/99VbkTnzGu/V1nm1ObFy2N
	 KF6c4YKeaBVEt8u15IhU/B67Ahpc1/Pt6WZszmPnSPQjq2kjQTP53A1/6lTxidC8Zbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:To:Cc:References:Subject:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=kc4JxA4oLV2cD3I8qO/oFdhUmfplw+Qj25xSsg4iPpI=;
	b=l0Treoo4SqK8Q7DlPA/HM8KAnXpf82wle0k7PKG9ivxCzzlMlyyIijm7JSzGFhbqRuF8
	 Hx/4xiK3pSlA8VZdEMslpANRlP53N44mfBQGuN7W7eCCm84F3Fc4BJhHZEbxOtYjYFMPL
	 dd4e4yZO9tloqe86o6381E8EXYwYeTZbaPTBHKbMNu0VDe8gWwvZMv5KfqDrlJnaGYrSs
	 /a8HzbAfrKqH3UNvjBFAHj42YZbHya2fWJGjeJuvbUC/ZrnDRAsnygxlRjw4H7XCeN1TU
	 dxuiKib5elv/MQOYFlpkzf0fB+Yn2gTzblijjnMvWq/pQN2YGY0A4s3aOke+HZ5ISug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=crgXRfSw;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D4A8606A32E
	for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 14:00:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D4A8606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=crgXRfSw
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3282db206d3so4886860eec.0
        for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 06:00:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797602441; x=1798207241; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kc4JxA4oLV2cD3I8qO/oFdhUmfplw+Qj25xSsg4iPpI=;
        b=crgXRfSw3695h49/HEBX4oiwo9fXvQGEZNiG80xudV3bwm5d1EIO8aCLxsyFJW6FAz
         zQTy13f/Ir7tKnshSjHNLiJL+2E+WVDr3H6idAtgtIS5cFOybUpbB2udmvtauJH6NO41
         Mf9j4zoWuL0dIH2nCgejeMlMlKb8IgLi+0qpoirkimQSMjwS2x080P8fE0dvrLOJikos
         PuQ5yP4pfromBzi8gaMj6nn3hjWuoXtnZ3PYmOEUVsMtJq//CkHdrjXnTSa354SnjLvu
         93/pU6vDE8UNTbZeCNjmcCnqU33VVh7s0ZUyH8MUSQ+kg4tFu8TNTzYwpTlyvSvlM8ni
         EhxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602441; x=1798207241;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kc4JxA4oLV2cD3I8qO/oFdhUmfplw+Qj25xSsg4iPpI=;
        b=KNI3w/jKeDylJevHbjPTwyNR7fB18h3YDEFoc83ZD3HNZbAQpBxsVJctIDWusF0Wnu
         11A+wA8DPwFBwYRkLbR047K1GCP51AyiEncKtZP+YhLz7/2IToSv2w/L0W4cNEsenHxL
         XyNXAuWjH9G5NWUQofhVs/rXNU6H20mOGbd3/zqpQBpdCJIDcCskYjGXVjS/upGJ1njH
         tEs0BB61gYINH54GinaPuxU86pefkuFjRnC0YRt7V9xAw10UXk98VTPiVTRi/lSqfPB9
         znrIYs8V68Qn57KOs84h+KdgrPsrUFieftpKX7dAaKk/YvImj/RfvhKkS1Ad1E1SdjGr
         12Ig==
X-Gm-Message-State: AB4q+uHdq/sJV1TVpY3acTyodO7GlcWNzBR3v4MplPEYGlq/UrVHKo3h
	dRZBUhwJgLiG5vKBYBC/dQ+f2HVoqFjAIGwaik45bzhysQasjtmbGqau29roXZoVjMc=
X-Gm-Gg: AZFdTZfjwx0XSqzAh4LquLecwgqcy2lpFkj420Zn/iWZOa48pPoJhIyPlMt1eqgomqK
	42DEYoW27lu2GHnwYr4RGCARfwLJD9FOd9HswkR0od7rtuE+PzZLG2K2hG5svFoNYfvSCSK4jdO
	h88x01kq7fPBI1tekuZpAFKHKnWDNa1t5jMsZhlj+jj6Z/aQc6yQhLUw7uJUtKlbBVZ/SaKc1OT
	WWncSuiMxqlmP6T6mhmFJDWmN/MyQyREzM/xy2v3NuexX/Eb7SypffCegZi838R72Eo9ppWhRva
	TIMkMuwrFwHSsFKl0+OTzGNGBXEBgzOOuZA2KixGFtG8NOlJ4ajzxLfcjis700otrELUALs/kis
	b5pcVsHflFIVkuNgv3/SuYefkVneksS9qG6PTFvj8bKUU8dQRh6djuTUeoEvgjsC6lnjWaoKS43
	q2lx5rJWyu1C7XQziNwx+55UA+HxmtwsxfuNK511FkVZuN08Rl05oMUMgZQb3YX9b7t/RHfJ28J
	DEsb9N9CzJBrigB5it7oMPETv8XG5opqlP7wmBS9enJLGKVwvta956okWpFGXt9fUwNrwgdyEUO
	9y5NDhYO3RNnBj2unVN6ulKnRFp/wkbZWVBJIQnjezVPuiTiCHJx5Wdnv+EL70TAGBNwNkFipCq
	AArYDRVD/8KxUbfmcgyZCUOMtb/XGmg3PtFP2LmC8xoiiHYeNp0P6gAyacoDaXjZeVANslg==
X-Received: by 2002:a05:7300:3251:b0:38a:7059:7c67 with SMTP id 5a478bee46e88-38a725c77bemr6635341eec.12.1797602440967;
        Fri, 18 Dec 2026 06:00:40 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9fa2sm32736740eec.9.2026.12.18.06.00.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:00:40 -0800 (PST)
Message-ID: <50b5deea-2652-47b9-b299-49d369aa8195@kernel.dk>
Date: Fri, 18 Dec 2026 07:00:39 -0700
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: tom.leiming@gmail.com
Cc: linux-block@vger.kernel.org, csander@purestorage.com, josef@bacik.io,
 shao.mingyin@zte.com.cn, stable@vger.kernel.org
References: <cover.1797567835.git.tom.leiming@gmail.com>
 <6b5da8e27f2e737065e4ae34b73ba06fe128d0a5.1797567835.git.tom.leiming@gmail.com>
Subject: Re: [PATCH 3/6] ublk: let the cancel helpers take a drained flag
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <6b5da8e27f2e737065e4ae34b73ba06fe128d0a5.1797567835.git.tom.leiming@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

What follows below is an LLM review of the patch.

> @@ -2887,9 +2887,14 @@ static void ublk_cancel_cmd(struct ublk_queue *ubq, u16 tag,
>  	 * then this uring_cmd is canceled next time, or it will be done in
>  	 * task work function ublk_dispatch_req() because io_uring guarantees
>  	 * that ublk_dispatch_req() is always called
> +	 *
> +	 * @drained: no request was in flight when ->canceling got set, so no
> +	 * such task work exists, and a request seen started here is heading
> +	 * to __ublk_abort_rq() or waits for a post-flush. Don't skip its
> +	 * command.
>  	 */
>  	req = blk_mq_tag_to_rq(ub->tag_set.tags[ubq->q_id], tag);
> -	if (req && blk_mq_request_started(req) && req->tag == tag)
> +	if (!drained && req && blk_mq_request_started(req) && req->tag == tag)
>  		return;

The flush data request which waits for its post-flush is skipped here
for ublk_uring_cmd_cancel_fn() as well, and that caller can't pass
'drained'. Killing ublk server while emulated FUA writes are running
hangs for good, with or without this series:

  kublk add -t loop -q 2 -d 16 -r 1 img
  echo none > /sys/block/ublkb0/queue/scheduler
  fio --name=fua --filename=/dev/ublkb0 --rw=randwrite --bs=4k \
      --direct=1 --ioengine=io_uring --iodepth=8 --sync=dsync \
      --time_based --runtime=30 &
  sleep 1.5
  kill -9 <pid of the kublk server>

The device stays LIVE, the main thread of the server is a zombie and
one thread keeps running in the io_uring cancel. It hit in the first
round here, on for-7.5/block and with the whole series applied. With
the series, debugfs shows for hctx0:

  {.op=WRITE, .rq_flags=FLUSH_SEQ|IO_STAT, .state=complete, .tag=0}
  {.op=WRITE, .rq_flags=FLUSH_SEQ|IO_STAT, .state=in_flight, .tag=1}
  {.op=WRITE, .rq_flags=FLUSH_SEQ|IO_STAT, .state=in_flight, .tag=2}
  {.op=WRITE, .rq_flags=FLUSH_SEQ|IO_STAT, .state=in_flight, .tag=3}
  {.op=WRITE, .rq_flags=FLUSH_SEQ|IO_STAT, .state=in_flight, .tag=4}
  {.op=WRITE, .rq_flags=FLUSH_SEQ|IO_STAT, .state=complete, .tag=12}
  {.op=WRITE, .rq_flags=FLUSH_SEQ|IO_STAT, .state=complete, .tag=13}
  {.op=WRITE, .rq_flags=FLUSH_SEQ|IO_STAT, .state=complete, .tag=14}

Tags 0 and 12-14 are writes which ublk has ended and which wait for
the post-flush. The server has fetched these tags again, so their
commands are active, the requests are started and req->tag == tag:
->cancel_fn() skips them each time io_uring retries. Tags 1-4 are
owned by the dead server and are only aborted from ublk_ch_release(),
which needs all commands to be done first. And blk_kick_flush()
doesn't issue the post-flush while flush data requests are in flight
(fq->flush_data_in_flight), and nothing completes any more to kick
it. So nothing gets out of this.

No task work can be queued for a request which ublk has ended, and
after patch 2 such a request is MQ_RQ_COMPLETE, so the check can be
narrowed to the requests in flight:

 	req = blk_mq_tag_to_rq(ub->tag_set.tags[ubq->q_id], tag);
-	if (!drained && req && blk_mq_request_started(req) && req->tag == tag)
+	if (!drained && req && blk_mq_rq_state(req) == MQ_RQ_IN_FLIGHT &&
+	    req->tag == tag)
 		return;

With that on top of the series, the above gets to QUIESCED and is
recovered by a new server in 12 of 12 rounds (6 with -r 1, 6 with
-r 1 -i 1), and the ublk selftests still pass. 'drained' is still
needed for the request on its way from ublk_prep_req() to
__ublk_abort_rq(), which is in flight when the single scan meets it.

The skip came with f40139fde527 ("ublk: fix race between
io_uring_cmd_complete_in_task and ublk_cancel_cmd"), so this isn't
caused by the series. But it is the third path which waits for the
wrong requests, and test_recover_06 could cover it with a third mode
which kills the server.


-- 
Jens Axboe

