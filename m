Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584185;
	b=Jpt35kiNDZ0SoD83pIQ1gG5AwxS/uASGjn6XxHLQpDUsdwe04CpcPmsyiyf0wBKSSEg0
	 44bqz816n2/o+0iSAOSKENjCNAT2ysUtdIKtStwIlyAdH2KLgk3OImgRoukgGFQNQHU5E
	 hK3vCgrDK4XtZHEBCyhoWsRtmkozee/98Y3cuZI7h+A8QnwumpsPkWKju/UftAGj5O3bd
	 lM7mwY9dA1JGVKKyPn9gWatImW9XhxCJQxRygnNYmeMFUd2fCFb5SNK7E9IR2/jCnup16
	 9xVRlr051yaVmVorpqwBSR3XGaLC0aR42hj0fYmpFVt4hhJlo3BCB8rnbL4dZYibI5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NsdcpNg/raaO0Kwm6S4QPvZigLnzAv+no0foZfftQIc=;
	b=yB1QGT6Bka2IxmomId7ZuH4tAq3tN3jr8+nG6w8z3u5jsdHMEwgnRaMQsRZV92vJpVmM
	 oyv94CuqtkYwvc++FvPH79tKnF/ZzZ3lpF4SeMWx2NtH5TUxU1pwpMCVzGUyHufdl5VU5
	 igarOSQTNuLfHzHABRQDdzzDs3BWExZLaNv/WGgyd5kT5pxxsBewnOo+5K49JwJnPOZqH
	 4I8oQJSW1C2pAgAumuU35mtx/xBmzsLyYHSzU1Xh2stNywpvnRb1NW53sWod+rvCbj6tB
	 Z7xadfTraDpI0l71SRh8QpVBlzOCkZfac9u/uI4xRBVySLdp2kAX9LVLzqZh4lpNpKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jU70U9tc;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE0E6606A32D
	for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 08:56:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE0E6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jU70U9tc
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d60183f9so1554703c88.1
        for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 00:56:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797584184; x=1798188984; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NsdcpNg/raaO0Kwm6S4QPvZigLnzAv+no0foZfftQIc=;
        b=jU70U9tcyzhDiIJKLACVvnoehjKbEwHoliuar0BxlcNlB8+OlCmfLz5mWnc5vuruhp
         zS2EFChwAEMjpnrHFRASjNJKPKhfESgqDTN8asaHsMW023fo3foM46kbyhFmzQ6RGe92
         lORYFcrvL87n836e3LnxxCqEicyqlXK21gqPEorEHCKTPfL5334XCSN9EwEUcVUTBnr4
         J41Y2vJrlFHexxaxGfOe9ZqYBNUA/1ixVHJFPafpztDuEGSQchsP0OKT8xTPN53TrO0J
         QCTxVbwsOU65ZEYJOC0ljEfc8sX/vlF/Tf21yNgGozeoPPeonlkUNU/uOLwbRSkiKZHP
         1GEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584184; x=1798188984;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NsdcpNg/raaO0Kwm6S4QPvZigLnzAv+no0foZfftQIc=;
        b=1RC28jhzklRJqF5uFGh8cDuhC+fKYJ9JG7+2scVMGe5Cc78aTh35BJvk/hgfotmANv
         zLNBCfflivnjB8Ipn1veDh8J+DyxpuGuOr2Z1YIDITEXxOKWCY5zwj3JeCISVFblzNjU
         Dpdc8s+mNdX/oqnO+R3Zjb8Clcra2jurUfHE0sT42+EU4Uedush4np+qds9ZoZcbrn60
         hQ4gUhRK5B4Bvp3HDlMnuRF/0iMd83K+m7/liKAMfoVF26Gf2nAQCKvI589PyjRPKTpX
         imbXQ8Xx0Aii4RZL0UajIQGPBRtKYQ1JdTn5tvS5h2+SoBC8pTav/sU0PlPFHiJ4ub7c
         cz1w==
X-Forwarded-Encrypted: i=1; AL+hErENXazArXbhcOZmsJMezVnY2LdMknfvkJt0I2aBK6QIQ1EOgz3dmgEj/pQ7/QSD/2N56JduvQ6iKneXmA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGfDb5vnV1ZmxKqYncqRsGeL6fCfBEl/dREfd1Dnj6+nwXIHV2Y
	Oj5Tos/9CvJ6dpJHQ1vbSWXEGG7wDZ9Re93Mid2PK6JkDEJ3leslLUjC
X-Gm-Gg: AZFdTZfi1voGLRM9/9POmmo9VhQDge5Ct33bqliUbsUYxEGHcdIHzbTCAYzkmBnlxLa
	SdYEePkYw4TOIAE9kIY2Gvp+gpHmfn7gS4rFpEXMAOzM9Fcb7xIsk6jsRq/1/P+vQvv50x25JuG
	ZGqL6UDQxKoKouOIqgeERVjm3Hx2D8jfp5MhGroPUVpQLO2C+Yvqb5D+by2Uq/jTnoLUX8jOHAu
	CIbDOd+czszsZZg6Tq1XXrPN2Jmzow8QvqQxDkumS45tdZJPzSc1jw/xGaLJmHJLsa2MuBnlzAt
	82x1BFnySNsmVaLIcOymbQTw8+gtQm1Ne4t48eGU2biT06gUDyvc/eVAYwDPbVHG2o4ASGSxizC
	aKBpcXsNEOCdI8RzKqSrZ6mU6dnG0o+XsY0W/jD17nMBBe4Y+ctqIzqTHsBlOvgjK1i3RHBWkIr
	M+JuYK9Z02hymjcd+isY+2gwDn7Q+JYc1xp8hbnfY8znOmvaO4SGTUdXeoJQVFJ8fYYOvk+H4YJ
	36BtDndIW0xQ5+dcQEe0IRCqqQC7sgUny+Am8Vd10vn/q5F3KJ9K7EUQDJ+5hkXT+vBWfqgWony
	YIoFNzc79SWcKjVtffRMqucDqDPbLkyPrjJ7Eohzksx78g==
X-Received: by 2002:a05:701a:814a:20b0:1b7:7922:68b6 with SMTP id a92af1059eb24-1bc038ef9dfmr4000375c88.2.1797584183733;
        Fri, 18 Dec 2026 00:56:23 -0800 (PST)
Received: from jm-X870 ([2001:e60:317c:a815:aa44:709b:ef7c:4a8f])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm23928307c88.6.2026.12.18.00.56.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:56:23 -0800 (PST)
From: Jaemyung Lee <ldc.jml@gmail.com>
X-Google-Original-From: Jaemyung Lee <jaemyung.lee@samsung.com>
To: lsf-pc@lists.linux-foundation.org
Cc: Jaemyung Lee <jaemyung.lee@samsung.com>,
	linux-scsi@vger.kernel.org,
	linux-block@vger.kernel.org,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Avri Altman <avri.altman@wdc.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Bean Huo <beanhuo@iokpp.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Hannes Reinecke <hare@suse.de>,
	Jiang Jianjun <jiangjianjun3@huawei.com>,
	Andreas Hindborg <a.hindborg@kernel.org>
Subject: [LSF/MM/BPF TOPIC] UFS driver architecture: defining block and SCSI boundaries
Date: Fri, 18 Dec 2026 17:56:17 +0900
Message-ID: <20261218085617.1492482-1-jaemyung.lee@samsung.com>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi all,

Andreas and I would like to propose a Storage session on the subsystem
boundaries of the Linux UFS driver.

The current UFS driver uses the SCSI mid-layer for normal I/O and parts of
error handling and power management. At the same time, ufshcd directly
manages UFSHCI queues, UFS task management, device commands, the UniPro link,
controller errors, and much of the device and platform lifecycle.

Our initial RUFS RFC [1] explored a different boundary: a UFS host driver
connected directly to blk-mq, while retaining the SCSI command, status, and
sense semantics required by the UFS specification. The review asked whether
this is a real architectural improvement or merely a second implementation
of parts of SCSI.

The RFC did not establish a UFS feature that requires a separate driver, and
we no longer use that claim as our rationale. This proposal is not motivated
by non-standard data commands or bypassing the standards process. Our narrower
motivation is that UFS error-handling and power-management policy is split
between the SCSI mid-layer and ufshcd. Their interaction has repeatedly
required deadlock and ordering fixes. For example:

- 88b099006d83 [2] reverted running UFS recovery as the SCSI
  eh_strategy_handler. SCSI EH blocked the PM requests on which UFS recovery
  was waiting, and the handler also left shost->eh_cmd_q unprocessed.

- 7029e2151a7c [3] fixed a system-suspend deadlock: suspend held host_sem
  while waiting for START STOP UNIT, SCSI EH blocked that command in
  SHOST_RECOVERY, and UFS recovery waited for host_sem.

- 01d5e237b339 [4] fixed a resume-path failure where SCSI EH restored the
  device after START STOP UNIT timed out, but the command retry still failed
  because the host remained in SHOST_RECOVERY.

The latter two fixes handle PM command timeouts in the UFS timeout path
instead of in the generic SCSI EH path.

The in-SCSI alternative is a complete UFS eh_strategy_handler, as used by
libata and libsas. Such a handler must own every failed command, retry or
finish it, and leave the SCSI EH state consistent. It would still retain
the SCSI EH thread, host-wide request blocking, scsi_cmnd ownership,
the SCSI PM/device hierarchy, and the need to order EH against PM requests.

The proposed per-device SCSI EH work [5], which proposes recovery of one
device without immediately blocking the whole host, is also relevant.
We would like to compare this approach with a UFS host control domain
attached directly to blk-mq.

Since the RFC, we have studied the SCSI-UFS paths in more detail and extended
the prototype [6] with error handling. Our position is that one UFS host
control domain should own request and controller-event recovery, while blk-mq
continues to own request allocation, tags, quiescing, requeueing, and final
completion. RUFS reorganizes recovery processes into Task, Logical Unit, and
Host/controller scopes.

The prototype demonstrates this ownership model for error handling. For power
management it remains a hypothesis: the history above suggests that PM should
share the same control domain, but we have not implemented or proved that yet.
We also do not claim that userspace compatibility is solved or that the
standalone design is already a valid replacement.

James Bottomley warned during the RFC review that the required SCSI
functionality is larger and subtler than it first appears, and the omissions
will surface in the field, especially in error handling. The RFC was
incomplete in exactly this way.

UFS does not need every generic SCSI EH stage. Target and bus reset have
no UFS counterpart, and ufshcd implements only the abort, device-reset,
and host-reset handlers. UFS response UPIUs provide autosense data, so RUFS
does not need the generic REQUEST SENSE fallback for transports without
autosense. The UFS and sd functionality that remains relevant must
nevertheless be complete.

The current status against the gaps raised by Bean Huo and Bart Van Assche is:

Implemented:

- SDB and MCQ timeout recovery through QUERY TASK, ABORT TASK, LOGICAL RESET,
  and controller restoration.

- Typed UTP, UIC, link, and fatal controller-event handling.

- Residual count handling, bounded UNIT ATTENTION/BUSY retry,
  request disposition, and fail-stop behavior.

- Recovery, device-removal, and shutdown serialization.

Not resolved or not implemented:

- Discards of 4 GiB or more currently fail.

- Write cache and FUA are not advertised.

- LU discovery scans 0..bNumberLU instead of using REPORT LUNS.

- Shutdown does not send START STOP UNIT.

- Runtime/system PM, /dev/sg*, /dev/bsg* and zoned UFS are absent.

Normal I/O has been tested on PCI and Qualcomm SDB hardware. The new EH paths
have only been tested on QEMU so far. The tests cover timeouts, ABORT TASK,
LOGICAL RESET, controller restoration, malformed completions,
and recovery/removal races. Some fault tests use local QEMU-UFS changes.
Logical-unit and controller recovery have not yet been tested or validated
on real hardware.

We would like to discuss:

1. What SCSI EH guarantees or responsibilities are still missing from
   the UFS Task/LU/Host-Controller recovery model?

2. What implementation, validation, and migration criteria are required
   before this architecture could be considered as a possible replacement?

3. Which existing UFS management and userspace interfaces must remain
   compatible, and where should that compatibility be implemented?

The prototype is written in Rust, but the session is about UFS architecture
and subsystem boundaries, not the implementation language. We plan to post a
new patch version by the end of March 2027 as a basis for discussion. It will
include the EH work above, but we do not expect PM to be complete by then.

Our goal is to identify incorrect assumptions and missing responsibilities,
and to agree on what must be demonstrated before deciding whether this
architecture is worth developing further.

[1] https://lore.kernel.org/rust-for-linux/20260912-rufs-private-v1-1-716db733e655@samsung.com/
[2] https://lore.kernel.org/linux-scsi/20210917144349.14058-1-adrian.hunter@intel.com/
[3] https://lore.kernel.org/linux-scsi/20221018202958.1902564-11-bvanassche@acm.org/
[4] https://lore.kernel.org/linux-scsi/20260605112034.3802540-1-hongjiefang@asrmicro.com/
[5] https://lore.kernel.org/linux-scsi/20251128143143.1947791-1-jiangjianjun3@huawei.com/
[6] https://github.com/SamsungDS/rufs/tree/rufs-7.3/public

Regards,
Jaemyung Lee
Andreas Hindborg
