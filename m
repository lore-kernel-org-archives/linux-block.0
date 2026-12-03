Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263262;
	b=Xv8VkHZbzALf8ZZlqcpp5NbUb62gqv8+GhayKgEKzoNOhe5iJPzFC/wInMdOFucKoxXt
	 fKJ8TxPe6hfi+cLOWT3H0uvcD6/lFIjvSeiPp9K5NN4Yv1OmKMTOOeUK+S9bLL7RzqDG/
	 Uy8ZIu0TuFk9KJeJXYE4cVRUD/RQBbaJBLRDm2b17E/I67qjZwA9pi/qAc5XNkTofzHY0
	 gN65BAI0biw+ilfA4wYjoOYPzKxlS65wJSD33bScmckfwDvY4ePqe8uXCXW7918PbnFlR
	 seH37TuHbtisNyBz6THyl1W3jB0Yz+FCdke+WuY67i/lQCuvvah4YOluBsmKXpZ/lPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=Zgvrbm31zKWqx9gQ51J/rUUfg7jy9TtPPvZPYlsmMsE=;
	b=mLpMjxOO6QZtUQEmTI2ljQd2hwNGv96xXlqV3wlclZGa/mMFJ+HUhCyd6o76rPC+iRWg
	 ay5T9ImA26OEFmi+u+ez6dTk9MJJB/s/78/VucXfar+uonS2Hzu8lmAeKwj38cmQNlZDh
	 aqeahFkKG7GDGiGwQfk5r6CAdBp7M19oVncvGk114G7S0vFkv1thoDcXO7i5a2dawxBwm
	 XL2KpE78gZc6X27ohzmLrzlhWEQEqWs5ivPITVKAM45zI66CheYHhbGc+iBWKTvNGUaup
	 URseuVt/iiDY3a0gN2Pf3bULMOWX4qny5XgJL7QfZ520cyNqK2+tPy2r+6cPlxkF7Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=qDt8kHGW;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87668606A33F
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:01:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87668606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=qDt8kHGW
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyXF69hBzlfl8g;
	Thu,  3 Dec 2026 02:01:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263257; x=1798855258; bh=Zgvrb
	m31zKWqx9gQ51J/rUUfg7jy9TtPPvZPYlsmMsE=; b=qDt8kHGWIKt7T9R0TjFQj
	U/2zyR+r2m3XxH99cCGXM5sEroHQYpXjSgrBqi5yYp/5HLpCdBMgBrzf1D+4fwwp
	NtBrOsLY90GBv3kfMRzULPEjhbJneNyWEM2f8zjU03ErQOwlhQ5CVC0723aekxpR
	/gHgVS+Q+CgWrH2Xo0blM0oxxkFNbcdjBIbcgYY7tFoS3tBLsfMySLQcwt+pO8i6
	6pAd6wVp2SbqbIvaciww+pok5RMsgqLbMY+0kSFAbZo/GACM+qGfHq+K/2rIqnIj
	LYwUocVsMnIqlwrUaY6gtOOsmxQzUAIzpb5XjF0vNjSAQR5r4fnGOaiXUa9NcG8C
	Q==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id lNV_U8zhxzHT; Thu,  3 Dec 2026 02:00:57 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyX76t5szlfvq4;
	Thu,  3 Dec 2026 02:00:55 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH 07/52] badblocks: Add lock context annotations for bb->lock
Date: Wed,  2 Dec 2026 17:59:30 -0800
Message-ID: <b5425647d61ed6f6623eddad648de33dfb73ee8d.1796261587.git.bvanassche@acm.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796261587.git.bvanassche@acm.org>
References: <cover.1796261587.git.bvanassche@acm.org>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

The badblocks helper functions that modify the bad blocks state are
only called from inside write_seqlock_irq*(&bb->lock) /
write_sequnlock_irq*(&bb->lock) sections. Annotate these functions with
__must_hold(&bb->lock):
- front_merge()
- front_combine()
- front_overwrite()
- insert_at()
- badblocks_update_acked()
- try_adjacent_combine()
- front_clear()
- front_splitting_clear()

The helper functions that only read the bad blocks table are called
either from inside a write_seqlock_irq*() section or by
_badblocks_check() from inside a read_seqbegin() / read_seqretry()
section. Clang's context analysis treats the latter as holding bb->lock
shared. Hence, annotate these functions with
__must_hold_shared(&bb->lock):
- prev_by_hint()
- prev_badblocks()
- can_merge_front()
- can_combine_front()
- overlap_front()
- overlap_behind()
- can_front_overwrite()
- _badblocks_check()

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/badblocks.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/block/badblocks.c b/block/badblocks.c
index ece64e76fe8f..2528b4481ea8 100644
--- a/block/badblocks.c
+++ b/block/badblocks.c
@@ -455,6 +455,7 @@
  * table.
  */
 static int prev_by_hint(struct badblocks *bb, sector_t s, int hint)
+	__must_hold_shared(&bb->lock)
 {
 	int hint_end =3D hint + 2;
 	u64 *p =3D bb->page;
@@ -480,6 +481,7 @@ static int prev_by_hint(struct badblocks *bb, sector_=
t s, int hint)
  */
 static int prev_badblocks(struct badblocks *bb, struct badblocks_context=
 *bad,
 			  int hint)
+	__must_hold_shared(&bb->lock)
 {
 	sector_t s =3D bad->start;
 	int ret =3D -1;
@@ -533,6 +535,7 @@ static int prev_badblocks(struct badblocks *bb, struc=
t badblocks_context *bad,
  */
 static bool can_merge_front(struct badblocks *bb, int prev,
 			    struct badblocks_context *bad)
+	__must_hold_shared(&bb->lock)
 {
 	sector_t s =3D bad->start;
 	u64 *p =3D bb->page;
@@ -550,6 +553,7 @@ static bool can_merge_front(struct badblocks *bb, int=
 prev,
  * merged from bad->len.
  */
 static int front_merge(struct badblocks *bb, int prev, struct badblocks_=
context *bad)
+	__must_hold(&bb->lock)
 {
 	sector_t sectors =3D bad->len;
 	sector_t s =3D bad->start;
@@ -587,6 +591,7 @@ static int front_merge(struct badblocks *bb, int prev=
, struct badblocks_context
  */
 static bool can_combine_front(struct badblocks *bb, int prev,
 			      struct badblocks_context *bad)
+	__must_hold_shared(&bb->lock)
 {
 	u64 *p =3D bb->page;
=20
@@ -607,6 +612,7 @@ static bool can_combine_front(struct badblocks *bb, i=
nt prev,
  * it is unnecessary to clear p[perv] after front merge.
  */
 static void front_combine(struct badblocks *bb, int prev)
+	__must_hold(&bb->lock)
 {
 	u64 *p =3D bb->page;
=20
@@ -625,6 +631,7 @@ static void front_combine(struct badblocks *bb, int p=
rev)
  */
 static bool overlap_front(struct badblocks *bb, int front,
 			  struct badblocks_context *bad)
+	__must_hold_shared(&bb->lock)
 {
 	u64 *p =3D bb->page;
=20
@@ -640,6 +647,7 @@ static bool overlap_front(struct badblocks *bb, int f=
ront,
  */
 static bool overlap_behind(struct badblocks *bb, struct badblocks_contex=
t *bad,
 			   int behind)
+	__must_hold_shared(&bb->lock)
 {
 	u64 *p =3D bb->page;
=20
@@ -672,6 +680,7 @@ static bool overlap_behind(struct badblocks *bb, stru=
ct badblocks_context *bad,
  */
 static bool can_front_overwrite(struct badblocks *bb, int prev,
 				struct badblocks_context *bad, int *extra)
+	__must_hold_shared(&bb->lock)
 {
 	u64 *p =3D bb->page;
 	int len;
@@ -715,6 +724,7 @@ static bool can_front_overwrite(struct badblocks *bb,=
 int prev,
  */
 static int front_overwrite(struct badblocks *bb, int prev,
 			   struct badblocks_context *bad, int extra)
+	__must_hold(&bb->lock)
 {
 	u64 *p =3D bb->page;
 	sector_t orig_end =3D BB_END(p[prev]);
@@ -776,6 +786,7 @@ static int front_overwrite(struct badblocks *bb, int =
prev,
  * the location is indexed by 'at'.
  */
 static int insert_at(struct badblocks *bb, int at, struct badblocks_cont=
ext *bad)
+	__must_hold(&bb->lock)
 {
 	u64 *p =3D bb->page;
 	int len;
@@ -791,6 +802,7 @@ static int insert_at(struct badblocks *bb, int at, st=
ruct badblocks_context *bad
 }
=20
 static void badblocks_update_acked(struct badblocks *bb)
+	__must_hold(&bb->lock)
 {
 	bool unacked =3D false;
 	u64 *p =3D bb->page;
@@ -815,6 +827,7 @@ static void badblocks_update_acked(struct badblocks *=
bb)
  * overlapped with the bad range (from bad table) indexed by 'behind'.
  */
 static bool try_adjacent_combine(struct badblocks *bb, int prev)
+	__must_hold(&bb->lock)
 {
 	u64 *p =3D bb->page;
=20
@@ -987,6 +1000,7 @@ static bool _badblocks_set(struct badblocks *bb, sec=
tor_t s, sector_t sectors,
  */
 static int front_clear(struct badblocks *bb, int prev,
 		       struct badblocks_context *bad, int *deleted)
+	__must_hold(&bb->lock)
 {
 	sector_t sectors =3D bad->len;
 	sector_t s =3D bad->start;
@@ -1030,6 +1044,7 @@ static int front_clear(struct badblocks *bb, int pr=
ev,
  */
 static int front_splitting_clear(struct badblocks *bb, int prev,
 				  struct badblocks_context *bad)
+	__must_hold(&bb->lock)
 {
 	u64 *p =3D bb->page;
 	u64 end =3D BB_END(p[prev]);
@@ -1185,6 +1200,7 @@ static bool _badblocks_clear(struct badblocks *bb, =
sector_t s, sector_t sectors)
 /* Do the exact work to check bad blocks range from the bad block table =
*/
 static int _badblocks_check(struct badblocks *bb, sector_t s, sector_t s=
ectors,
 			    sector_t *first_bad, sector_t *bad_sectors)
+	__must_hold_shared(&bb->lock)
 {
 	int prev =3D -1, hint =3D -1, set =3D 0;
 	struct badblocks_context bad;
