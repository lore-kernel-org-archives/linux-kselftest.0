Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797160388;
	b=QtNWvWoanD8z+VnHHrJJMI5XeLXL4rWwJgTtPTRnAfjQj96QAvBZSuw+YHG0rdDCELMm
	 mymtatMPQovYkSNMMTY/oPw0sRgDkkPAAZQFZwa8ssGH8/vNF7o9859i+FQU1XXQhHJfV
	 7lx/gJYC708YM5ygkwQNmoWCP2jKl2iLCVr5bL/MESiWU1qdIanVjI0+9nSt/1rEmE5ae
	 imyMn76YW71bkECkTAA6omrA7a+YpOwAEDcH2QGGr2VEH9HQxRr71Mfu7k3zqzq8i3Pzd
	 RQ7x1/zBn7ib69RHH70x6O7zoScYWkWj/hTAD6oWyqSnwKxDbX9A0O68mXdeR7WtkHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797160388;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=1QF3tUUhMnpV2QbgSQzc4Sz4ZYcXIvTOGynodMvOyxw=;
	b=OaTZzVXgi+LFhlpuWD00YYjdhycrrDyBIpCYcP/nsHe8fvB08eKC9qxDDgDsprOp1aHJ
	 9cu9/80+fxtXmyZX45rloxZ+/w1mQzF/YLhkBljAmaSKJMSPsHXJVCYGq1sBODjM/Ms2b
	 kTq/+cxJ4w7MhPq9cs7n1QkGNAX1xzyHM+ogl2LAvnjuaF1ePTBHjlAzVThix5DJCSsmS
	 gnJLt5N6mKZZYewLBTOUlQfWAOp8ddNLIiIPl4O5qTB3wUBNnlRyc6SrS/4GnA1jgmZbI
	 NaqIAkTQtMkSG36sinW+cvWnYk7DF7D6S/22wXWd8YVluhkZEeMvI4b9nnujrL0UvGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wnm37b1i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0875D606A31D;
	Sun, 13 Dec 2026 11:13:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wnm37b1i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33D041F00936;
	Sun, 13 Dec 2026 11:13:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797160387;
	bh=1QF3tUUhMnpV2QbgSQzc4Sz4ZYcXIvTOGynodMvOyxw=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Wnm37b1iiLgJuAr3QqNKgfs8iLLLoBqkaW6y8NVABpqpDAmu3EmdoJURmp3b1yO0L
	 /7WlaDN37sVM+qQHrM5zgunIPuwPKmg+x2VJ78N+ETNW5iMmoX15MyKUziU+tUjlv3
	 DY7QfbBEgol140uAD3VLl7CaoQnwd36LBp9TIO5Wm6Yg8OyF5O5nrUGcGE/E+Nvg42
	 02CnyMkErXKJ/9EIVNEGEwzitKS9Vu092Ghl6Zvj0SYy3GmGKQOFMU9b5XeZqCXEDG
	 A11TPIHfoH1wa+jUeokp6WZ+78k6pEhuKfc0KEbegte/KN/V4pgJwKlmJQZ+Hotb8z
	 FYxk2QOu/P4TQ==
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 1/2] mm: memfd_luo: pick up seals added after
 preserve at freeze
From: Mike Rapoport <rppt@kernel.org>
To: Long Wei <longwei27@huawei.com>
Cc: rppt@kernel.org, pasha.tatashin@soleen.com, pratyush@kernel.org, 
 shuah@kernel.org, akpm@linux-foundation.org, linux-mm@kvack.org, 
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, hewenliang4@huawei.com
In-Reply-To: <20261130023247.2728481-2-longwei27@huawei.com>
References: <20261130023247.2728481-1-longwei27@huawei.com>
 <20261130023247.2728481-2-longwei27@huawei.com>
Date: Sun, 13 Dec 2026 13:13:01 +0200
Message-Id: <179716038181.3624414.4279812146678345240.b4-review@b4>
X-Mailer: b4 0.16.1-dev

Hi,

> A seal added to a memfd after the memfd was preserved with a
> liveupdate session is accepted without any error, but once the kexec
> handover is over the retrieved memfd no longer has it: the change
> silently disappears instead of being rejected.
> 
> memfd_luo_preserve() snapshots the file seals into the serialized
> state, but userspace may keep operating on the memfd until the
> handover, by design, so the preserve-time snapshot is naturally
> incomplete: a seal can be added at any point in the window between
> preserve() and kexec.  memfd_luo_freeze() only re-read the file
> position and retrieve() replays the frozen snapshot, so those window
> changes were never picked up.  Freeze is the last point before kexec
> where they can still be sampled; there is no second chance after it.
> 
> Re-read the seals at freeze time, mirroring the file position
> handling: freeze is the final snapshot point and changes made after
> it are not preserved.  The new seal set is only revalidated when it
> actually diverged from the preserve-time snapshot, and the validation
> must fail here rather than at retrieve(): while the old kernel is
> still in control the live update can still be aborted, but after the
> handover a seal that memfd_luo_retrieve() cannot replay would already
> be past the point of no return.
> 
> Fixes: 8a552d68a86e ("mm: memfd_luo: preserve file seals")
> Signed-off-by: Long Wei <longwei27@huawei.com>
> ---
>  mm/memfd_luo.c | 27 +++++++++++++++++++++++++--
>  1 file changed, 25 insertions(+), 2 deletions(-)
>
> diff --git a/mm/memfd_luo.c b/mm/memfd_luo.c
> index 6b68220275ebe..08524125475e2 100644
> --- a/mm/memfd_luo.c
> +++ b/mm/memfd_luo.c
> @@ -54,6 +54,9 @@
>   *   File seals set on the memfd are preserved and re-applied on restore.
>   *   Only seals known to this LUO version (see ``MEMFD_LUO_ALL_SEALS``) may
>   *   be present; preservation fails with ``-EOPNOTSUPP`` otherwise.
> + *   Seals added after preserve are picked up when the file is frozen for
> + *   kexec. Freeze is the final snapshot point: like the file position,
> + *   changes made after it are not preserved.

This is not true for every seal. memfd_luo_preserve_folios() pins all the
folios of a non-empty file with memfd_pin_folios(). With those pins held,
F_ADD_SEALS(F_SEAL_WRITE) goes through memfd_wait_for_pins(), finds the
extra references and fails with -EBUSY after its timeout. The same applies
to F_SEAL_EXEC on a file with exec bits set, because there it implies
F_SEAL_WRITE.

This behaviour predates this patch, but since the text now describes what
happens to seals added after preserve, it should say that F_SEAL_WRITE
cannot be added to a preserved non-empty memfd, so that users are not
surprised by -EBUSY.

>   *
>   * Non-Preserved Properties
>   * ========================
> @@ -322,7 +325,9 @@ static int memfd_luo_preserve(struct liveupdate_file_op_args *args)
>  
>  static int memfd_luo_freeze(struct liveupdate_file_op_args *args)
>  {
> +	struct inode *inode = file_inode(args->file);
>  	struct memfd_luo_ser *ser;
> +	int seals;
>  
>  	if (WARN_ON_ONCE(!args->serialized_data))
>  		return -EINVAL;
> @@ -330,10 +335,28 @@ static int memfd_luo_freeze(struct liveupdate_file_op_args *args)
>  	ser = phys_to_virt(args->serialized_data);
>  
>  	/*
> -	 * The pos might have changed since prepare. Everything else stays the
> -	 * same.
> +	 * F_ADD_SEALS takes inode_lock, so sample the seals under the same
> +	 * lock to get a consistent final value.  f_pos is sampled here under
> +	 * the same inode_lock as preserve did; freeze is the last snapshot
> +	 * point for both.

The inode_lock does not serialize f_pos. f_pos is protected by
f_pos_lock, which callers take through fdget_pos(), and lseek()/read()/
write() on the memfd can update it while freeze holds inode_lock.
Sampling f_pos here is fine as a snapshot, but the comment suggests that
the lock makes it consistent, and it does not.

I'd keep the comment about the seals only and keep the ser->pos update
outside the locked section, as it was before.

>  	 */
> +	inode_lock(inode);
> +	seals = memfd_get_seals(args->file);
> +	if (seals < 0) {
> +		inode_unlock(inode);
> +		return seals;
> +	}
> +
> +	if (seals != ser->seals) {
> +		if (seals & ~MEMFD_LUO_ALL_SEALS) {
> +			inode_unlock(inode);
> +			return -EOPNOTSUPP;
> +		}
> +		ser->seals = seals;
> +	}

memfd_get_seals() cannot fail here. It only fails if the file is not
shmem or hugetlbfs, and the same call already succeeded in
memfd_luo_preserve() for the same file.

The MEMFD_LUO_ALL_SEALS check also cannot trigger right now:
memfd_add_seals() rejects anything outside F_ALL_SEALS with -EINVAL, and
F_ALL_SEALS is identical to MEMFD_LUO_ALL_SEALS. It is only useful if a
new seal is added to F_ALL_SEALS without updating memfd-v2, so it does
make sense to keep it for symmetry with preserve. But the commit message
presents it as a necessary abort point, and it should say instead that it
guards against future seals.

Because seals are only ever added, the "seals != ser->seals" condition
adds nothing. This would be enough:

	seals = memfd_get_seals(args->file);
	if (seals & ~MEMFD_LUO_ALL_SEALS)
		return -EOPNOTSUPP;
	ser->seals = seals;

with a negative return value handled the same way if you want to keep the
error check.

-- 
Sincerely yours,
Mike.

