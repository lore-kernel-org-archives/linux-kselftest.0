Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797603732;
	b=zrnZEesGnSgfY+6/N8YvjWO7tjcmCN4AeC/dkvySClIFIaLoy178OfjFFnGt4LfBiAjr
	 L/p0ShjwupzYcsxbjD1/d9hpD1YzJuWWgqDsGV2Hrx91JeVWe4t01bCtojaQwvWhSbr7F
	 XboK2k1GZT4CfmBvDVgEbmvDXulBqcXBWk1drwpoVlnM3Nw8QvGyiOtzu0WT0oPbSxHA+
	 h3NuOpBtxICB23/kpo0Z7lcoCp2pkcwlUzIAtofhp3fFzWoDd7+lWxecftV5KZDILY+QY
	 xCQdQEC6ywJuwKLB84hnAeodY2Nj2EpspeNQJrjR/gBMYvNgnnxeMAd3An4xZtetuTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+pMXGZBH/wG6QsmK2SR9aeYQ+XpITBN0oHSA6ePP6xQ=;
	b=TTR6vUeZuujrDNEizPQjVkwW4YxgfTjSm6XAD5jiJ6u/h8zpgUo/0nm3PvW89YI44A1L
	 0hMjTjtPXkX7wyDZ9XsXDtJusW7h0bYkly1y5vFP1+drF/OATFO1q9Ja7aeWdrmIAcTQy
	 jkWPuCNfCA26HZOzfv8j6sGP8SwzcVSjHgym1Fp2IF0cgfcGzA1kdOVwNhIoeLN7+NW2i
	 cj32ThYM9LpzJHsMotHmMjxfUfoQrPRTu1oCitafOwRpu3YcD4zqJ/35Nvhb1Oj9iK3wx
	 P8gq/kkMgi8AzTIP6KTqNM4H05AOcB+kfpeluH+FfdOinCa8C5U2QjPQe90MtSjnMzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sHw9DvOj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94312606A32D
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 14:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94312606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sHw9DvOj
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5cd9b3131so216454c88.1
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 06:22:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797603731; cv=none;
        d=google.com; s=arc-20260327;
        b=cHuMBuGcBv2DMj18MadXRLDatOt3E0eUP8hXCbW0NZWP4fHr5Y9u/JaZiLmiJWS84b
         MjEKNolsDCyd7HFg0yZHSD5+NpTXfSV40xytr3Xx5jNmWIHSCvMvlDn7cswnLCtg4lkK
         eE4mb4+N4rA4MekKPWbgUWFs0nV2rQoI781EOjA+oZ2X+Hk8+7raKt1D9UcNV4FjlchI
         1eCjk2EunX6SoZhhPtmCfPGtHP7G9h+/05qRG+cQsMzrfPxiiUmoOmDyEg5LxolGrYg1
         SBorEiUka1RC+jffvSfbDgpsva+89D6Mvzzonp/OcSCUCShMlLh/SobHCOqvhtNwvK3d
         fGoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+pMXGZBH/wG6QsmK2SR9aeYQ+XpITBN0oHSA6ePP6xQ=;
        fh=6bs+HUa05s7AW7VG+5XylYbzZ0S+g/r1DM6pltkdj5s=;
        b=syqlID6dIH88/ZUHC2CzhrLlJS633MlQO1C/eq31T8UNx2X0a56vhTT4DPgYF1ZT0b
         em0j3FlQ4Cm3qJQqIpvUNYtn49H3duGAnpYNDGSTuqBYDJqx4OD3Ti9diguvceBBmWZK
         lQ5+zzuU9sHcWlFaDSQ8J22xm5wd7uPFDjmas8a6JLEqnUlQBZnsJQ5A6wh1b59i4M3M
         JaqS+3ISnvgsGoBk4qB9YjBP6iM5l6wgmxSTPuOipGykhIm2w7eSK241M5wfytot5MZt
         Vfz8whQpd8RhKiJH9TzNAXpiaY9BAfeZ/am4M/0x7wl9/Iu58zDpo4Tiqb7lsMvo7jQc
         1nAw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797603731; x=1798208531; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+pMXGZBH/wG6QsmK2SR9aeYQ+XpITBN0oHSA6ePP6xQ=;
        b=sHw9DvOjgnE8kRWMyXGbSwUhe1Bzvp0Db5iHt5wE+CZM+ZaH9jifuRx5hpp0LUCDk4
         XIF4KI8gNsZ+Ny3Xhx+OKpML3HTnAbLw5wYfFRAG8DBvhe+dJaoCSFuT16fQkXhNbN0g
         C9f+qxvP8A64cIqeubvCZoAShDWLi/ccKX5P1JRF+Zucva4LrtQAjwmBPFFqfqZDs4Oq
         n2QVMf71TPEnAEqpI5ZiRnyU80hohUJV3aQrFRbEJq8L9kH5vOciL8zTeGWzBAfIpDIL
         LyDzb6gZUr1Nwa4GI4cq5PzMzfBP/VSlXhwNIJCBp3D59Frn4qrv6tO0+R4RPp+C0Ldb
         P9Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603731; x=1798208531;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+pMXGZBH/wG6QsmK2SR9aeYQ+XpITBN0oHSA6ePP6xQ=;
        b=xciz6grEO6LibqvpeW7Q42cvD3VB3ycoDtgj4izd+eIsNM1ky5xhygv8btLV4omZgD
         1JS2paJeCWycNO1obF7wrBQXTyyp9o96yhC1Mo7UAOoxqbNp2LfJZM/BQUP489MlpKL+
         afnX8RYVf30yy4VLQrPvppwCm56wT4lPxCtL7iDxRv6y2PhulLzJztWMCsDCCV4zN2GY
         p6m/yBByhVAM5+afTT8zmUxCr0AfQPByRR8d0PD88PcGS4EXLJSBATLzchqxJCGiTKrj
         e8/ASWsS3+yN4tN8iAmNn8bdZdL4y1SC6ezlu6Hyv+HtLy0jBDeWlU1nF8Srhyz83xAr
         8VZw==
X-Forwarded-Encrypted: i=1; AL+hErF/8mePYLldHvO+iwJ5ltIX98jfZL4HYKNSyu7Hoann62FDK+R+lXitu0gWyTpXkPc0yWVjX0ni2fQVJOTZqrM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHodfNJ1El1cGuLxWXO9UK2klD3sCx0M8bvkfGD6U5Tby5iv2QC
	UDjKt4r7LKTct4zn3hNwKpLh35xC0l5Ci4dm27zo26huqaemF6jQxJvdf1EaBRo0kKSD7t3wiA2
	0D/uBxJnXZJ9164iGxQePFZV07qqPLRI=
X-Gm-Gg: AZFdTZcuVfFq+IPR5JVDFTPuHrqH9YAGbgClxRtPkmaqC+SjY8RJU60pioxUhNzMMni
	TTcq4tZvjzx5gHNET0v1w00D+tUFFMaTF/C/fdS8U+MsrZ9G2gTtug8R064QtorjyIGKtiw4QX0
	aadbr3nyK9J5puhJShPYLTXV7RbqCCbiP6BJpEawYxuN/hwbEEfB/CMcO5+XM3n7wc+jczuRa7N
	zY8i03sIJ21IAIO6TNcfT8ciODhgdjI7cybaeblX/hu4D5lj7DXWg/2IQLLqMTxTSHDXBSZ7yKj
	3GO1sVt63hpsPvorGwmN2gOtkBQJr4vmotrx+giZjbJiF1rTIh0sIl2ExkdEw3WzvlE/hgGaZtr
	FFfgW9fzKjKDZ17AEaEaGp+udodqckr6xUFnLIQoyLzhUrISOxEgavUpFW/wnywUcUtLfN9bxIl
	L3LFV+eA/zLlf1h1UPHW/aKeUhFIi0pKpyu2UrO6dqW0KFoZ79Hg==
X-Received: by 2002:a05:7023:c9db:20b0:1b6:f9b:bdf9 with SMTP id
 a92af1059eb24-1c0731d28bbmr20037c88.11.1797603730476; Fri, 18 Dec 2026
 06:22:10 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211192621.1056520-1-bradley.morgan@linux.dev>
 <81349221-730a-4528-a2cb-5fe0b3851539@kernel.dk> <EE77A77B-139F-48D4-93C2-A40959445937@linux.dev>
 <20261215-eiern-banken-stark-433308821f35@brauner> <g7juigdr42bkw26hlrybt3lu5tnz5zi2v4os2gv6epg3wqxhsv@pk3o6go2ziyf>
 <fdb86316-28a0-4be9-a92f-20b75eaad1d1@kernel.dk> <ead78f46-f868-4d1c-8f07-ec8060c3e400@kernel.dk>
 <CAGudoHFf5ed7R=t7XR1-BLB0DUYkv5d4_Hj=DFRxTWz7S9nj7A@mail.gmail.com> <ab266018-f1ff-4a13-8dda-b52a214f2526@kernel.dk>
In-Reply-To: <ab266018-f1ff-4a13-8dda-b52a214f2526@kernel.dk>
From: Mateusz Guzik <mjguzik@gmail.com>
Date: Fri, 18 Dec 2026 15:21:58 +0100
X-Gm-Features: Aa3M54q4-XJorMw3JhlCNhZANNFk3zUz4QUtDtp5OS7uFZpya292q2CYhKEjlMM
Message-ID: <CAGudoHFsQgyw=_o8pgm7PgW9d7Gx-5S05LYyWZVZmPNdOm5gNQ@mail.gmail.com>
Subject: Re: [RFC PATCH 0/8] exit: Add NANA - Notification Aggregator for
 Nested Activity
To: Jens Axboe <axboe@kernel.dk>
Cc: Christian Brauner <brauner@kernel.org>, Bradley Morgan <bradley.morgan@linux.dev>, 
	linux-api@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, oleg@redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 3:10=E2=80=AFPM Jens Axboe <axboe@kernel.dk> wrote:
>
> On 12/18/26 6:59 AM, Mateusz Guzik wrote:
> >>> Promising idea imho, I'll take a look at that.
> >>
> >> OK, so I did that, and ran some testing too. One interesting fallout i=
s
> >> that the mutex of the percpu allocator in mm_init() is the limiting
> >> factor for a plain fork(). That's kind of sad, honestly. Taking a look
> >> at that separately, not included in the below, just worked around it
> >> with vfork()/exec
> >>
> >
> > That's a known problem I ranted about at length. It has some
> > experimental solutions, but the work has stalled.
> >
> > See https://lore.kernel.org/all/CAGudoHHeqvtK83ub1FPuc4JYk4XMxPM+Es=3DP=
p3V0Zq-EKGBs5A@mail.gmail.com/
> >
> > You can probably add this to get rid of the bottleneck for the
> > benchmark purposes.
>
> Didn't care too much about it, just worked around it with vfork()
> instead. Separate topic, and didn't want to nerd snipe myself on that
> front.
>
> >> Find the mix of patches here:
> >>
> >> https://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux.git/log/?h=
=3Dio_uring-waitid-ms
> >>
> >> A wait takes tasklist_lock for reading to look at its children. Each
> >> fork, exit and reap takes it for writing. With many CPUs, a workload
> >> that makes and reaps tasks spends most of its time on that one lock.
> >>
> >> This series has two parts. The first part removes tasklist_lock from
> >> the wait path. The second part lets io_uring reap many children at a
> >> time.
> >>
> >
> > The seqcount idea did not work out?
>
> It did, but it only helps to answer the "is there anything to report"
> side of it, reaping still needs the lock. Did try it and tested it,
> didn't gain anything on top for my testing. Hence I didn't include it in
> the series.
>
> If we want to reap without the tasklist_lock we'd need to exclude the
> write sections that do a basic EXIT_ZOMBIE check followed by an
> EXIT_DEAD store (eg reparent_leader(), __ptrace_detach(), the leader zap
> in release_task(), de_thread()) to avoid a  double release_task().
> That'd either be a cmpxcgh swap of all of those, or a lock. And the per
> process lock was a much smaller change.
>
> With that lock in place, the seqcount look on top of it benchmarkred the
> same here. In a 128 cpu vm, vfork+waitpid at 128 procs runs at 289k/sec
> on master, 379k with the series referenced above, and 378k with the
> seqcount added. With the per-process lock, it's entirely uncontended and
> hence there's nothing that the lockless path saves on top of that.
>

Oh, ok. you went further than I thought. I was merely eye-ing getting
rid of read locking in the scan thing and still needing the write lock
for reaping.

Not going to protest that. :)
