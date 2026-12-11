Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796988492;
	b=PTTxD1tdyiPzIZ1Js513nKkI4wx+zwNApr7gDMytC19/K7pjq4Rk3Yn/WOxPEvhy4vcs
	 HgThH+R6kMzyMvt/KpoYlITiuPwmt8CiVIEBxiVD3fYtrVriJZuFEEZQ2X9wkWGmrwUHH
	 a+wHXD8aJ0y3l5G0RKbD9dz1CaInqm/9wMgqoegYBv5KNCuJ9V+OievbG0W51x66raOvR
	 tYc67qYBpFzLwzbRY4Rco7zz2uWbT7/mRDp34HApcwfHg/aAeTJg+eneFHgctgPcR0sn5
	 LQiOZWkeU4nz/N8hT+ROudpxI4JmHmTtykEN77Jmd/opvoNwFMQ6pYpv5NKOst8NtHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988492;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=5TUOfIvg9Ocp/BJFxNDYTfEFG/RTUE7lDPoY+xBSnPc=;
	b=VaV8OR7i1REh/9wpjF+Cy7VK1f1Sj6KyVvnnwVgw/ufr9FWdSzd2YXVtacVdakKW2Tum
	 eSZmHoSpAgaBo1PfbZkpo9jItV3Btv/X+0U4JPSkobbuA43iq0wJVze03v0w2QHzonpuS
	 3y4pskwx0JIodoIkP6+UznfEDxleY9B+VhfwqCMj/WdLbhwdf0pxu8saVsOmeeR/chhYA
	 bdgAd0OaVWI6uOmNNhjyGi3xebk0kFVidCvYhQEhBi+3E71nlvCMS6dYXDB9otvHekigP
	 z3dt2qPxaA5a68wWcQovlnNtHgEH/03o85jVRKlh6xtVRosjvIyHI1fPWpOll/miKIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jW9EzxAK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDA4C606A31A;
	Fri, 11 Dec 2026 11:28:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jW9EzxAK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 736EC1F0092B;
	Fri, 11 Dec 2026 11:28:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796988492;
	bh=5TUOfIvg9Ocp/BJFxNDYTfEFG/RTUE7lDPoY+xBSnPc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=jW9EzxAKnYR7UWO7/d2T+4SD6BPpsZyIcQFedl36IlZ3FtVgqsbJeJISAjteehLk1
	 bq+j+FjObPbwwbAHMzUvIXDDldutTSq9u6PiKkoTPSwNmPXDC4kmugpeN8NW36DLsZ
	 lTjb7O6mTAoVg2uk9jAEfMML0a7ONytNU8BhmXcCyr4S053tN/4HAH6UTyZPipU8oV
	 WbOCuV8A8OLlHVwz6BdO9WLbmhonjdHkHBKWpPJhHfA5k4Vo4EDCBCDNRL3rDfYQ6Q
	 R4EL/xrWKMEhOOqB47tnXxg938u8isEaWtjLb0Z4X81+i5sY6xLu+YzfdeAsQuZQ7e
	 S4FlMZQl5IkQQ==
From: Christian Brauner <brauner@kernel.org>
To: Shuah Khan <shuah@kernel.org>, Li Chen <me@linux.beauty>
Cc: Emanuele Rocca <emanuele.rocca@arm.com>, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261209104456.3286155-1-me@linux.beauty>
References: <20261209104456.3286155-1-me@linux.beauty>
Subject: Re: [PATCH] selftests/pidfd: match pidfd_info padding to the UAPI
Message-Id: <20261211-datum-aufmischen-reiskorn-edd0f35dbadf@brauner>
Date: Fri, 11 Dec 2026 12:28:09 +0100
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
X-Mailer: b4 0.17-dev-79e7b

On Wed, 09 Dec 2026 18:44:51 +0800, Li Chen wrote:
> On i386, the selftest copy of struct pidfd_info places supported_mask
> at offset 76 and is 84 bytes long. PIDFD_GET_INFO encodes that size in
> the ioctl command. The kernel needs 88 bytes to return supported_mask,
> so it clears PIDFD_INFO_SUPPORTED_MASK and both supported_mask tests
> fail.
> 
> Add coredump_pad after coredump_code as in the UAPI definition. This
> puts supported_mask at offset 80 even when __u64 has 4-byte alignment.
> 
> [...]

Applied to the vfs-7.5.pidfd branch of the vfs/vfs.git tree.
Patches in the vfs-7.5.pidfd branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs-7.5.pidfd

[1/1] selftests/pidfd: match pidfd_info padding to the UAPI
      https://git.kernel.org/vfs/vfs/c/03e72c8939be

