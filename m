Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833474;
	b=JTUjidIag4h8UhMWo6fNmAlimtxOx9NehpsYdmQpiy0YGvsSVguyi5uRKpgIQpmrAyqI
	 sfosmhwHXg2P6yYS0atwATk9MsCYhFWWsbfHVuscolrEkEqj1ksOTLwOarncvJmvlyiPg
	 t1ZL1ZiLGriaVN9ItzceBT2yBPRTQy44UQhcqzbwWWVu70wbKdEl1oFmSdxZxufkNymNq
	 PjRfZ86DiKEhufmPBPRoc5xts4Pd2mouIdebW2e0gr6Wc5e/elZYNWjUT7xfqtP5d6Ydm
	 zN74TsQm6mTOTmN/ztjityKDU16VAHIdmeimOFHIT4qQz9oK83yZ05vfVAy4l+TatBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833474;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=6d3HaRnIh9mSOXegvmDl0hUdMe5NkZFXMpFF3oSH0Jc=;
	b=lRRagKwI8okXkmGVnwlVrkBt3i2gWWrTRC/Nb6eB9qMvv13cxK4JcRG0xutRmwVYJSDF
	 FC03I0xibTU7QOnH0IMrAwI5zqYYeXJz07rjVBlahUm6KL7FiKc+G2Pws15GVMt3J+ULB
	 lZqFc0mRA9u+puKlAqcxf60KVUtJ57tf0cjmHf9fGri7+E8Ww3+8n/TucNzVIe6Q0bEdY
	 6uWwEYP1On++Gsqor+v4RZNnefbI9a8URLyLmiVw+07zByvSJIYsB4CUZnAcO/1ABOnge
	 r+MC3XMEFNagCwXqBJECtUuB0pJbMcLGMnCucFH0e+t4FgZb33c8QY0duYnujF7yaSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="eqEdsh/a";
	arc=none smtp.remote-ip=95.215.58.162
Received: from mta1.migadu.com (out-162.mta1.migadu.com [95.215.58.162])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60AAC606A32D
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 16:24:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60AAC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=eqEdsh/a
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Hm37L+sCKUIM9q3sLI8rfzCMQBxDhqiaI0SBUtBEvSg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796833465; v=1; x=1797438265;
 b=eqEdsh/awkoClkWVaYCmcCOoKnrgZreBO1+qRpRbYGIuyKggulGSLJUfolqWhdhRACNblB/l
 1BbgqRaqo3ZYPtpxsZ0s2622Cr5S+Mcj56zIrQisiYvhyw15IIVEkuBd3GyRSE2ou2zCBlOHVb5
 ws/RXKTZPJ1bb1JUPzFrJl+A=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id e44b3c2f1472ac1b;
	Wed, 09 Dec 2026 16:24:25 +0000
X-Mizu-Trace-ID: e44b3c2f1472ac1b
X-Migadu-Flow: FLOW_OUT
From: Bradley Morgan <bradley.morgan@linux.dev>
To: akpm@linux-foundation.org
Cc: linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	balbirs@nvidia.com,
	bsingharora@gmail.com,
	oleg@redhat.com,
	cyyzero16@gmail.com,
	thomas.orgis@uni-hamburg.de,
	shuah@kernel.org,
	Bradley Morgan <bradley.morgan@linux.dev>
Subject: [RFC PATCH 0/3] taskstats: complete TGID accounting and a lifetime task counter, v18
Date: Wed,  9 Dec 2026 16:24:20 +0000
Message-ID: <20261209162423.843454-1-bradley.morgan@linux.dev>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi all,

So this is a RFC, not a PATCH series yet. Dont apply it as is.
The semantics are the bit I need shooting down first, before
this becomes a real series.

It picks up the March thread from Thomas Orgis and Yiyang Chen.
Thomas wants a counter for total tasks over the group lifetime,
plus the missing fields filled, so he can get per process CPU,
memory and IO from TGID exit datasets alone instead of counting
every thread himself. Yiyang said in March that his retention
patch only covered ac_etime, ac_utime, ac_stime, nvcsw, nivcsw
and delay accounting, and adding the other fields makes sense as
a follow up, with a minor refactor to reuse the PID accounting
code.

Link: https://lkml.indiana.edu/2603.3/10973.html
Link: https://lkml.indiana.edu/2603.3/13249.html

You would be wondering why the TGID record is still thin. Right
now, in torvalds HEAD at b83b037f934ea2bca81cc159e11e6814bb435ac7,
tgid_stats_add_task() only accumulates delay accounting plus
ac_etime, ac_utime, ac_stime, nvcsw and nivcsw. The PID path fills
a lot more through bacct_add_tsk() and xacct_add_tsk() and
exe_add_tsk(), and none of that reaches the TGID record. So a TGID
query or exit notification still has zero in ac_minflt, ac_majflt,
coremem, virtmem, the highwater marks, the read and write stats,
and ac_exe_dev and ac_exe_inode. TASKSTATS_VERSION is 17, and
there is no lifetime counter field anywhere in struct taskstats.
Thats the gap, or something.

Patch 1 adds __u64 ac_tgid_tasks at the end of struct taskstats
and bumps TASKSTATS_VERSION to 18, in include/uapi/linux/taskstats.h
and in the tools copy, which is identical to it. Patch 2 fills
the missing fields in tgid_stats_add_task(). Patch 3 extends the
selftest in tools/testing/selftests/acct/ to pin the new fields
down, version, counter, and group walltime, on top of the existing
CPU non regression check.

The semantics, so you can shoot them down now. Counter counts
threads ever created in the group, not threads exited. That is
what Thomas asked for, and it is the number that lets him get
tasks per process from a TGID exit dataset alone. Highwater is a
max across the group, a sum would be nonsense here, and it
matches how the 2007 code treated it. Coremem, virtmem and the
IO stats are sums, same as the PID path does per task. Exe dev
and inode come from the group leader, that is the process binary,
and it is the only exe a thread group has. Group walltime in
ac_tgetime is set from the group leader, not summed, every thread
in the group shares the same leader so the value is the same
whichever thread sets it.

One thing I cant work out, and id rather ask than guess. The exe
and highwater reads use get_task_mm() and get_task_exe_file()
under the siglock in fill_tgid_exit() and under the sighand lock
in fill_stats_for_tgid(). The mm is still alive at both points,
taskstats runs before exit_mm() in do_exit(), and the exe file
ref is held by the mm, so neither put should be the last one.
But is that safe enough under those locks, or does the capture
need a different point? If it needs to move, say so and I will
move it.

I left the identity fields out on purpose, so the series stays
small. ac_uid, ac_gid, ac_pid, ac_ppid, ac_comm, ac_btime and the
scaled delay max and min handling are not touched here. The delay
max and min assignment in delayacct_add_tsk() is already being
looked at separately. If you want any of the identity fields in
the TGID record too, tell me and I will add them.

If this shape is ok I will send it as a PATCH series with the
selftest first. If the counter should count something else, or
the highwater should work differently, say so now and I will
rework it before any code goes out as a PATCH.

Thanks,
Bradley Morgan <bradley.morgan@linux.dev>

Bradley Morgan (3):
  taskstats: add TGID lifetime task counter, version 18
  taskstats: fill missing fields in TGID accounting
  selftests/acct: cover TGID v18 fields in the retention test

 include/uapi/linux/taskstats.h
 tools/include/uapi/linux/taskstats.h
 include/linux/tsacct_kern.h
 kernel/taskstats.c
 kernel/tsacct.c
 tools/testing/selftests/acct/taskstats_fill_stats_tgid.c
