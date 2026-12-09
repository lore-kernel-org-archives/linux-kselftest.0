Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.100.38.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838903;
	b=RD0kHduBFT/yVYe/U0JZG53rHZ03MgelWKW6iMWBkLsVGgBj5ESqbjVx/klKV4u/RKKL
	 s1zmgpK6QGYBszbVai6hmlwHWPDat0gj3ErH0vVrTJUYn7uGifk6Fi+869XaBCgDTLPup
	 kn+7YTeGskRkLjiTGFZn7XFTkfOECZ3qaQjvw9Vcgie4k9AkSGl3cF3bE7tC8q7rsCBhW
	 GtXnIFOA7fv4n56Ka8YmG2oER+rz9GpOY+u+x0WTntt6ehBHxCPYMMt1KHfQnpvd6D5ox
	 i6U2f5ji8t3KNcNC62ie/cFJ2HXZ5N1zQB8vhZLFYqQsqCTcCjnVUij4+dI6l2sIYTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838903;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 CC:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Rspamd-UID:X-Rspamd-UID;
	bh=Gg2QXvB48yUid6XFelB///EOrdgsHdfYreX6TT2c6bQ=;
	b=jtipmg1JlhVIwxfu/xXd0K+ztBz0QnzpKYdz1bfA1poVwRH5MqKAOAytHJ2pLN1arvpM
	 8vNuHpP07Xf8Hq5MQn2QiF4/2PYcrKQwL3PcrOGm5iaSkKsN+uJxGOriJ37XHcqkKrDWG
	 5DuAJbIi8MDNdAJgdNbF1cbHEYnFBhX4oe3uojLHO9vcvS7KAiYAT9+e1AXWrSoAOkTDs
	 wV+yCvZuinMqdk46ny5crysibveKrWkpT0PGmQOM71YLjufj13HDLGVBUqGBYXs9cm2UJ
	 8CNC3gm9uC1bnnMwRlwODNM3C9Lblpe1iDWo7biP1gROsY29MjQb5IaIR7OdsU48iBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uni-hamburg.de;
	spf=pass smtp.mailfrom=uni-hamburg.de;
	dkim=pass header.d=uni-hamburg.de header.i=@uni-hamburg.de header.a=rsa-sha256 header.s=rrzs003 header.b=g1eRxUXw;
	arc=none smtp.remote-ip=134.100.38.113
Received: from mailout.rrz.uni-hamburg.de (mxchg03.rrz.uni-hamburg.de [134.100.38.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9532606A33C;
	Wed,  9 Dec 2026 17:55:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9532606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=uni-hamburg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uni-hamburg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=uni-hamburg.de header.i=@uni-hamburg.de header.a=rsa-sha256 header.s=rrzs003 header.b=g1eRxUXw
Received: from mailout.rrz.uni-hamburg.de (mxchg03.rrz.uni-hamburg.de [134.100.38.113])
	by mxchg03.rrz.uni-hamburg.de (Postfix) with ESMTPS id 4jl3Q36JwPz2xFb;
	Wed,  9 Dec 2026 18:54:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uni-hamburg.de;
	s=rrzs003; t=1796838891;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Gg2QXvB48yUid6XFelB///EOrdgsHdfYreX6TT2c6bQ=;
	b=g1eRxUXw8mDDsrh1tT4VdUYhwpyf5LnOg51rJw3smy3pS2R9meVs79eNI+DlBiPOaCMIjH
	YM5QBK1yjUV33sIiIgU35k+ZF6QFlaeZdGx5scEqET/oLU1OFGnDx5fB8gzLugV8RTT7Db
	3Q40XUh7NN3WpFEZYcVDt4EjdqbWhwmSTQiWSJ1j2nRNG/p1pbEbkAMt7Mlg1sK3j7cVhJ
	J7OIscEdQwOKg8GLDyDyyn0ZXjLOpaOyi3eFv6LPJhm0W8YvY17tKrpm+pML3j9wkVsW+B
	ctDyUT/exYHPt1lNHUlHlp75Bh3oXvt13Nd94BXzwcNWOYOkrv/bO5185qoeHw==
Received: from exchange.uni-hamburg.de (EX-S-MR06.uni-hamburg.de [134.100.84.89])
	by mxchg03.rrz.uni-hamburg.de (Postfix) with ESMTPS id 4jl3Q33cTdz2xFY;
	Wed,  9 Dec 2026 18:54:51 +0100 (CET)
Received: from plasteblaster (134.100.32.91) by EX-S-MR06.uni-hamburg.de
 (134.100.84.89) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 9 Dec
 2026 18:54:50 +0100
Date: Wed, 9 Dec 2026 18:54:49 +0100
From: "Dr. Thomas Orgis" <thomas.orgis@uni-hamburg.de>
To: Bradley Morgan <bradley.morgan@linux.dev>
CC: <akpm@linux-foundation.org>, <linux-kernel@vger.kernel.org>,
	<linux-mm@kvack.org>, <linux-kselftest@vger.kernel.org>,
	<balbirs@nvidia.com>, <bsingharora@gmail.com>, <oleg@redhat.com>,
	<cyyzero16@gmail.com>, <shuah@kernel.org>
Subject: Re: [RFC PATCH 0/3] taskstats: complete TGID accounting and a
 lifetime task counter, v18
Message-ID: <20261209185449.40a36cf0@plasteblaster>
In-Reply-To: <20261209162423.843454-1-bradley.morgan@linux.dev>
References: <20261209162423.843454-1-bradley.morgan@linux.dev>
Organization: =?UTF-8?B?VW5pdmVyc2l0w6R0?= Hamburg
X-Mailer: Claws Mail 4.0.0 (GTK+ 3.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: EX-S-MR07.uni-hamburg.de (134.100.84.90) To
 EX-S-MR06.uni-hamburg.de (134.100.84.89)
X-Rspamd-UID: 7bec0c
X-Rspamd-UID: 315579

Am Wed,  9 Dec 2026 16:24:20 +0000
schrieb Bradley Morgan <bradley.morgan@linux.dev>:

> It picks up the March thread from Thomas Orgis and Yiyang Chen.
> Thomas wants a counter for total tasks over the group lifetime,
> plus the missing fields filled, so he can get per process CPU,
> memory and IO from TGID exit datasets alone instead of counting
> every thread himself.
[=E2=80=A6]

Thanks for picking up this! I cannot promise to test the patches
anytime soon, as I'm too busy just keeping the pace of building and
distributing kernels to fix the most recent RCE CVE, among other
pressing tasks:-/

But once it is in a shape that ought to be good for the real world, I
really hope to be able to give this a spin and compare numbers with a
simplified process/task counter program that just uses tgid stats.

> The semantics, so you can shoot them down now. Counter counts
> threads ever created in the group, not threads exited. That is
> what Thomas asked for, and it is the number that lets him get
> tasks per process from a TGID exit dataset alone.

This sounds like something I want, right;-) The model is a simple
multithreaded computational program that starts n threads that
basically live the whole time until process end. But of course, modern
applications like to start millions of little short-lived threads and
it is good to see those easily in our batch job reports. Ideally,
people should then stop doing that and use worker pools, etc. =E2=80=A6

> max across the group, a sum would be nonsense here, and it
> matches how the 2007 code treated it. Coremem, virtmem and the
> IO stats are sums, same as the PID path does per task.

Makes sense to me.

> Exe dev
> and inode come from the group leader,

Yes.

> Group walltime in
> ac_tgetime is set from the group leader, not summed,

Yes.


> One thing I cant work out, and id rather ask than guess. The exe
> and highwater reads use get_task_mm() and get_task_exe_file()
> under the siglock in fill_tgid_exit() and under the sighand lock
> in fill_stats_for_tgid(). The mm is still alive at both points,
> taskstats runs before exit_mm() in do_exit(), and the exe file
> ref is held by the mm, so neither put should be the last one.
> But is that safe enough under those locks, or does the capture
> need a different point? If it needs to move, say so and I will
> move it.

I am tuned for someone with better kernel knowledge answering that.

> I left the identity fields out on purpose, so the series stays
> small. ac_uid, ac_gid, ac_pid, ac_ppid, ac_comm, ac_btime and the
> scaled delay max and min handling are not touched here. The delay
> max and min assignment in delayacct_add_tsk() is already being
> looked at separately. If you want any of the identity fields in
> the TGID record too, tell me and I will add them.

I have to revisit my own program =E2=80=A6 you can see the code here:

https://gitlab-ce.rrz.uni-hamburg.de/admintools/taskcounter/

(taskcounter.c and actlist.c, mainly)

Right now it collects all tasks and sums / max-norms their stats
according to the exe inode or comm string, resulting in a total task
count and process count for the given exe/comm, along with the other
accumulated metrics.

The huge simplification in the work the taskcounter does would come
when it would be able to only look for TASKSTATS_TYPE_AGGR_TGID and
then get all fields, including the identity fields, in one stats struct
produced at thread group exit, for single- or multithreaded processes.

Basically, if I can fill the following

struct procacct
{
	char key[KEYSIZE]; // either built from major+minor+inode or ac_comm
	uint64_t tasks;
	uint64_t procs;
	uint64_t wall_us;
	uint64_t cpu_us;
	uint64_t read_bytes;
	uint64_t write_bytes;
	uint64_t maxrss;
	uint64_t maxvirt;
	uint64_t coremem;
	uint64_t virtmem;
};

just from tgid exit stats without bothering with individual task
exists, that would be nice. Strictly, this avoids using ac_uid and
ac_gid, as I work in context where I either want to avoid collecting
personal data on users or where the counting is only in a cgroup for a
batch job where it is clear who is running tasks, anyway. But these
fields should be present in the task group exit struct, IMHO, for users
who would like to do general accounting also per uid/gid (and maybe
aren't interested in exe or comm, for that matter).

I personally do not use the delay stats, so cannot comment on them
being necessary in tgid exit stats.


Alrighty then,

Thomas

--=20
Dr. Thomas Orgis
HPC @ Universit=C3=A4t Hamburg
