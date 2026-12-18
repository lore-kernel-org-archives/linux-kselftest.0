Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797602389;
	b=k9MXdlcIKut9KnTfC6G7Z3gcq03hJEaQQXwI44wFz5IKpNsypagpPIPvWUFNLJ6xeLRX
	 jysBedjU0QShYeyM16YVN1dropDRQcwcI11VQerYKGsfoXxqi4mIK0IT+8AynP1amwXzW
	 aOCc13V/xP5wasuB995TrHwDICzT5WloS+Ln4e0cAjIQTc3dTtelOjm3raS+6gKuyvP7/
	 SrN7hppGI11gfbCwzm+CSqYiDI+sjJ5qfGJ9foNGtXiYKfdFj6iS5VvVmmVT3R2uscwOv
	 IMuedYao8sIH3bEIX66B9RDVDfuM/ceHvl2QCgi2skNgwDisxDj6xScJmEuObfY5k6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6yRX8vQWRmWh88/EIiSo4ZxGAqZs/WXCOh+/tyhy2dg=;
	b=JdLd9ewgqQw5LtgKE0SVOPlN8rrXl3L9jNlaXHPTGKNYtN6AZ3NDka4ZBYt3QfPtvZLV
	 +EKIfXZ4x6DYfUNg5xUsiUmYq20HV02gtEP3wKVg2PfwNHGRKTWk4LSqCkwoWWiBMcPAg
	 uxeu/1wkWCx91N40Set6JG1uc2kJJrkLs6irXdRLLk6qTFmBEi2oVzTH+CsViA2e1TPeS
	 wHOrIXCFQQvT2qtHWdmw/tdTG3Lgl92iE7FelPGwCG2PLRydDzO/e4A1YWX6iWv5AS38c
	 aeux7uEwtqoXRQF5VPXmyGECp3GOH+nwWUqjdOyrp8sJyqZKcIULKR0ZLw+ySLHPvuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jYA7h6Mw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43B8C606A331
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 13:59:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43B8C606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jYA7h6Mw
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-15ea896ddc8so2429932c88.0
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 05:59:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797602387; cv=none;
        d=google.com; s=arc-20260327;
        b=DnBjUjkf/xUbLtGYeLEKEOczYXhRgPw5sXfl2Th+gxIWsaflVB1TpFd0lZNMhEkbZr
         TJ1p+OqksKXhkMpbz6p3jxra1fomJ3S8cNkIW3ky8Lwtk7AjbWRlwJ+qEldEFo+0fEJM
         8hl+KJ5x8eSrIGVOb1bP3SDhoMSzIbXaUhxJPZ2S+rktFanceaCZxs+L7r04ecI3DTCP
         7U0eqwyZLWOQfUMtp2FxLMTVN9IUtRJ4gQ9tfxxQLek9D3bCHNkAbiT6NYwp4kj+g3BC
         ouI8WMwsnDEgQ9yOyM/zUqeVIMlciyGfHOko+qO6TIGhpIMHB1IHeefVlf9bhKZiQNpv
         7Img==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6yRX8vQWRmWh88/EIiSo4ZxGAqZs/WXCOh+/tyhy2dg=;
        fh=FIo68vbot2HghU1zzkl58a61PhOvby15LjztMJ/L2DU=;
        b=GQZ84d/7EojHgHEQfCTXB5RbQMokXjkiqCHSkXlfS+hQ8f0dq8TA6j3bGxjg4+C/YO
         F8AJ0WuG82IpM2PObQNKibu/zOprqlJnMTgd/JCE0spvGaZrgxslECCIJA1r5OSVC+Dj
         luZ96ol2FV4Jh3vlX+KbxgbHbsjkfQuBYwcEilO4DztDWxSnocr8fOjmXkT+lmErrNwE
         EiBW7+uXdQIG7siJjoA9kKHSzh6zy2BIVpsYUnfnHEkc0XgyCphWgwRlZnvUJu4uPRIX
         CUniHLe5qdu1LwmybvJdf9bD4DbgmILNJAXa3vHT2MMPsh/shFd7nBuJAhghC2Q0P9KY
         4wYg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797602387; x=1798207187; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6yRX8vQWRmWh88/EIiSo4ZxGAqZs/WXCOh+/tyhy2dg=;
        b=jYA7h6Mw0DNWGBrHuT2rEKWV+WrB3lj8gREsdeka4dPCuPpHmpGJMlOn3eypJBU8bj
         8eShYvHxWiqGZX8u3Xg9v7b07NYLEpUeSJDcKsw28/BGPp3B4FI+TGMX6dXM+/20lSgY
         zmVFIes9+K3F2nopSVC8bkYWoyZGhweRJNXRWxMBKgLVrBQ38Jqa2ZmmbTqmg9jH5/Xl
         W7TDKKiI5vIuqk3VaZvMkEtTgbNF5amjymEpaOJUxQE6Hbwv9XxjgmzidMHUSEis3/vy
         WTmXOghbAC1bvSWNApyyiglZdtHnUhHloH643KOS3g3fufOgg95qyzs4OVw17cd67ueR
         2mjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602387; x=1798207187;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6yRX8vQWRmWh88/EIiSo4ZxGAqZs/WXCOh+/tyhy2dg=;
        b=v3anQHoIYVpVQByJO4EYlArvrGDBzc4PE7XJMSlW+nGuNFFahVYQ6cDQQr8szn30rH
         799KJ761A9Hs4sx5nBCqvZIW7J0Y1MH7CoxBqtDvjo8mC+qtf7Uk3C7KiZyRjU80sdvu
         LUQBizvCoU/8z4NvqhLX/4mPkpD2kaCDsneUzj3D1vBfkQ9fv7AVOPR2xpHr74nK5MOh
         kutNoDqjj3Asi3AUNtYT6k2qjR5/RvcN7HxB6W6gmBzsYO8clmlefTllw05ELMOsm6ri
         cJWjC9lbwsEYRhpxgARVF/7bkMSsW1f1kq66o3OwT0XV+ki+RtQFlheg3O55hFE1sf39
         0/6g==
X-Forwarded-Encrypted: i=1; AL+hErHks3rHnimmfwsmmnMYEi4c98lY7A+rniGMe1MweJeInKMxIS6CprBWwjEapk82Tv4d0xF0Rcjuwk460fYkLCA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdkzlgoJWpweLDJxffy1g8z0A6g0cZ6SmmdIb4rbqRK/bPhPpY
	NuICwtZYY7lcep5hBnH+MoSHOVAMAJvDUNpERWKcpSt4vrCKctQ7RcLwD2YOrPLwheP7QL6bb2S
	FqemwuCPEGx+/YmX2zdbJWPPE1uLEacA=
X-Gm-Gg: AZFdTZfKc2WeWALRh5DIeFiiLJK53ovt8gJ0iOBiFNnJFd72cs2nXnzmd/wffcaWywP
	bC2teeh4aZ4HU2cThgtQ/ZvvCV4M8pGa2quaDvOorqZ8tJkr8jztcB17IccPtRnTANVleWseBDP
	tGXzptCz8Bf5CGUs2XOz2nJaIx8cPnM2JVcTLg7HDfRx2nHZ6wbT6asEyzzfeVMByzpSSx/bAbR
	gwkyLdNjaf2BrDDkRRZF2ohk0yOz1ZvfNAnL3Pgphcs/kl7aJCP95ZtoxZz/02zG7CySAPSgUna
	y4klkPLMNYMS0cGXE6QvesWtypT9rBbWfRprwzKxsa5Ok/4K4ANufzveuHnNR8FHouUUWYkuZ6D
	Q+vU2ZWZldx+NN3o72PShAO9nqWL1zieXu126+5gXNJxXw9LyF4iZahuVXN9t4szwIKlCTmSnKq
	kz6iHyCsuRYDF4MKiWARH2srGXJTr4KRd/5thKlWoST+UbJ8BSAu900wbDmWaJQOmh+In2300=
X-Received: by 2002:a05:701a:cc05:10b0:1b3:ac53:da84 with SMTP id
 a92af1059eb24-1bc09c51a0emr5083966c88.32.1797602387168; Fri, 18 Dec 2026
 05:59:47 -0800 (PST)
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
In-Reply-To: <ead78f46-f868-4d1c-8f07-ec8060c3e400@kernel.dk>
From: Mateusz Guzik <mjguzik@gmail.com>
Date: Fri, 18 Dec 2026 14:59:34 +0100
X-Gm-Features: Aa3M54oqAq87A-OhdQz7_nw6ewGGa1mciLushnxVCVUPoAF3sSNoAfkguR-FplA
Message-ID: <CAGudoHFf5ed7R=t7XR1-BLB0DUYkv5d4_Hj=DFRxTWz7S9nj7A@mail.gmail.com>
Subject: Re: [RFC PATCH 0/8] exit: Add NANA - Notification Aggregator for
 Nested Activity
To: Jens Axboe <axboe@kernel.dk>
Cc: Christian Brauner <brauner@kernel.org>, Bradley Morgan <bradley.morgan@linux.dev>, 
	linux-api@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, oleg@redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 12:29=E2=80=AFAM Jens Axboe <axboe@kernel.dk> wrote=
:
>
> On 12/17/26 8:58 AM, Jens Axboe wrote:
> > On 12/16/26 7:48 AM, Mateusz Guzik wrote:
> >> On Tue, Dec 15, 2026 at 08:18:34PM +0100, Christian Brauner wrote:
> >>> On Tue, Dec 15, 2026 at 10:19:52AM +0000, Bradley Morgan wrote:
> >>>> On 15 December 2026 01:49:47 GMT, Jens Axboe <axboe@kernel.dk> wrote=
:
> >>>>> So yes, I do think io_uring is the right interface for this, and yo=
ur
> >>>>> refactoring is certainly useful for the last few io_uring optimizat=
ions.
> >>>>> Not strictly needed, but they do get us further.
> >>>
> >>> I don't think it has to be one or the other. Multishot waitid makes a
> >>> lot of sense for anything that already runs a ring.
> >>>
> >>> So I'm fine with having both. Both can easily sit on top of the same
> >>> code and report the same thing. IOW, the claim/finish split goes in o=
nce
> >>> and the system call and multishot waitid are just two ways to get at =
it.
> >>> That's how sys_waitid() and IORING_OP_WAITID work today.
> >>>
> >>>> Thank you, so so so sooo much for trying my series and deciding io_u=
ring
> >>>> should be the home, I have one short question tho, what about rusage=
? Have
> >>>> you tested/accounted for that? Since it seems you've got a better ri=
g(s)
> >>>> then me :)
> >>>
> >>> waitid_batch() always collects rusage for every child and there's no =
way
> >>> to turn it off. Rusage needs to be opt-in in both.
> >>>
> >>> For the system call it can just follow the model where the array size=
 is
> >>> determined by userspace and we have a reasonable cap in the kernel.
> >>
> >> I don't know if there are real programs where this helps and I'm not
> >> going to argue otherwise.
> >>
> >> I'm going to argue that the first order of business is removal of read
> >> locking in the waitpid path and whatever further work should build on
> >> top of it. Note this would also help the new machinery. Worst case,
> >> whatever new code must make sure to not get in the way of removing sai=
d
> >> lock acquire.
> >>
> >> Everyone's favourite workload of building stuff does have the followin=
g
> >> characteristic: first call to waitid & co after fork finds there is
> >> nothing to reap. If the call is blocking, the wakeup finds someone to
> >> reap. This can happen on all CPUs in parallel leading to quite a bit o=
f
> >> contention on tasklist_lock when paired with fork and exit paths.
> >>
> >> The first iteration which typically does not find eligible processes
> >> justifies taking tasklist_lock for reading. Even then, actual reaping
> >> requires a write lock.
> >>
> >> While the fact that the lock is global puts a ceiling in scalability,
> >> the read -> write usage pattern exacerbates the problem.
> >>
> >> I have not seriously looked into this in the Linux kernel and it may b=
e
> >> there is nasty stuff making it complicated.
> >>
> >> However, chances are decent this is solvable with a per-process (not
> >> task!) sequence counter updated on every reaping, reparenting and
> >> whatnot in lists the caller would look at. The fast path should be abl=
e
> >> to reliably walk the list and "consider" all threads without resorting
> >> to taking the tasklist_lock at all as long as the counter did not
> >> change.
> >>
> >> This is my $0,03. I am not signing up to doing any work here.
> >
> > Promising idea imho, I'll take a look at that.
>
> OK, so I did that, and ran some testing too. One interesting fallout is
> that the mutex of the percpu allocator in mm_init() is the limiting
> factor for a plain fork(). That's kind of sad, honestly. Taking a look
> at that separately, not included in the below, just worked around it
> with vfork()/exec
>

That's a known problem I ranted about at length. It has some
experimental solutions, but the work has stalled.

See https://lore.kernel.org/all/CAGudoHHeqvtK83ub1FPuc4JYk4XMxPM+Es=3DPp3V0=
Zq-EKGBs5A@mail.gmail.com/

You can probably add this to get rid of the bottleneck for the
benchmark purposes.

> Find the mix of patches here:
>
> https://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux.git/log/?h=3D=
io_uring-waitid-ms
>
> A wait takes tasklist_lock for reading to look at its children. Each
> fork, exit and reap takes it for writing. With many CPUs, a workload
> that makes and reaps tasks spends most of its time on that one lock.
>
> This series has two parts. The first part removes tasklist_lock from
> the wait path. The second part lets io_uring reap many children at a
> time.
>

The seqcount idea did not work out?

Adding a per-process lock to protect reaping is certainly a legitimate
option. For the nerds out there, DragonflyBSD did that several years
ago, but I never benchmarked how it pans out in that kernel.

That said, thanks for looking into it. I don't have the time to review
right now, but have an immediate feedback anyway: all the acquires of
the new lock should land in one commit. It is very much an
all-or-nothing kind of deal with it.

> The kernels
> -----------
> A is mainline at 7.4-rc7 and later, commit d74658b96e25.
>
> B is A, plus for-7.5/io_uring, plus patches 1-13:
>
>   1      Add signal->wait_lock, a spinlock for each process.
>   2-9    Take that lock where a child or a tracee changes: fork,
>          exit, release, reparent, ptrace attach and detach, and
>          exec. The lock that is taken is that of the parent and of
>          the tracer.
>   10     A wait holds ->wait_lock of its own process. It does not
>          take tasklist_lock for reading.
>   11-12  Preparation: pidfs_exit() can run with interrupts off, and
>          release_task() is split into a locked and an unlocked part.
>   13     A task that nobody waits for releases itself when it exits.
>          It did that with two write acquisitions of tasklist_lock,
>          now it is one. This applies to threads and to children of
>          a parent that ignores SIGCHLD.
>
> C is B plus patches 14-21:
>
>   14-15  Helpers: free a batch of pids, and get the CPU time of a
>          thread group once for accounting and rusage.
>   16-17  Split release_task() and the wait helpers into a claim
>          step and a finish step.
>   18     Add __do_wait_batch(). It claims many children in one
>          scan and releases them with one write acquisition of
>          tasklist_lock.
>   19-20  io_uring helpers for the next patch.
>   21     io_uring multishot waitid reaps in batches.
>
> Setup
> -----
> AMD EPYC 9754, 2 sockets with 128 cores each. The test runs in a KVM
> guest with 128 vCPUs and 32G of memory. Each vCPU is pinned to its
> own core on one socket. Guest memory is bound to that socket. The
> guest uses 3.2G at most and has no swap.
>
> Each kernel ran 8 times, in the order A B C. Each data point is a
> 10 second run. The tables show the mean of the 8 runs.
>
> "k/sec" is thousands of operations per second. "sys" is system time
> of the full guest for one operation, in microseconds.
>
> The children share the mm of the parent. Thus the tests measure the
> cost to make, end and reap a task, and not the cost of an mm.
>
> Syscall results
> ---------------
>                               k/sec               sys
>                           A     B     C      A      B      C
> vfork + waitpid(pid)
>    16 procs             218   255   254    73.3   59.3   59.6
>    64 procs             190   231   230   302.7  226.0  224.6
>   128 procs             235   293   290   301.2  236.5  238.1
>
> 16 children per proc, wait for any
>    16 procs             240   282   282    94.8   84.7   85.7
>    64 procs             213   258   257   293.5  242.8  243.3
>
> thread create + join
>    16 procs             372   372   373    35.4   35.1   35.2
>    64 procs             302   413   424   190.8  132.5  127.8
>   128 procs             310   427   429   202.4  142.7  141.7
>
> vfork, parent ignores SIGCHLD
>    16 procs             342   358   356    54.2   44.7   45.1
>    64 procs             269   322   322   223.5  159.7  159.8
>   128 procs             315   396   385   228.0  170.8  172.2
>
> Job server results
> ------------------
> 32 procs. Each proc keeps 64 short lived children in work and reaps
> them. "idle" adds 2000 children per proc that never exit. Mainline
> has no multishot waitid.
>
>                               k/sec               sys
>                           A     B     C      A      B      C
> no idle children
>   waitpid(-1)           212   251   252   229.3  201.7  200.7
>   io_uring waitid       218   259   264   225.5  197.4  185.5
>   io_uring multishot      -   241   240       -  213.6  212.0
>
> 2000 idle children per proc
>   waitpid(-1)            24   104   104  1773.2  450.7  458.3
>   io_uring waitid        25   106   105  1653.5  438.1  447.5
>   io_uring multishot      -   211   226       -  240.6  224.7
>
> Summary
> -------
> B against A:
>
> - A parent that waits is 17% to 24% faster.
> - Thread exit is 37% to 38% faster at 64 procs and more.
> - Children of a parent that ignores SIGCHLD are 20% to 26% faster
>   at 64 procs and more.
> - System time for one operation is 10% to 30% lower.
> - With 2000 idle children per proc, a wait for any child is 4 times
>   faster. That wait looks at all children. In A, all procs do that
>   with tasklist_lock held. In B, each proc holds its own lock.
> - 16 procs that only make threads do not change.
>
> C against B:
>
> - The syscall results are the same. The claim and finish split has
>   no cost there.
> - Multishot waitid with idle children is 7% faster.
> - The other results are less than one standard deviation apart.
> - In this job server the children exit 20 usec apart, so one wakeup
>   finds few children to reap. A load with bursts of exits shows more
>   from the batching.
>
> The standard deviation is 1% to 6% of the mean at 16 and 64 procs,
> and 10% to 16% at 128 procs.
>
> Testing
> -------
> - A stress test of wait4 and waitid against fork, exit, reparent,
>   ptrace, stop and continue, process groups, exec from a thread,
>   and ignored SIGCHLD. It ran for 180 seconds on a kernel with KASAN
>   and lockdep. It passes, and dmesg is clean.
> - The pidfd, clone3 and ptrace selftests give the same results as
>   mainline.
> - The liburing waitid and waitid-mshot tests pass.
>
> All done in a 128 cpu vm, no bare metal testing done just yet.
>
> Known change in behavior: a wait holds ->wait_lock with interrupts
> off while it looks at its children. Before, it held tasklist_lock
> for reading with interrupts on.
>
> --
> Jens Axboe
