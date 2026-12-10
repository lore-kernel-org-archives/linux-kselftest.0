Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873661;
	b=HQZUFLItwxU7F/c891b058NSae9C7JOtumfXl2Kvt1n+rEIAX+4y9FX6DTZEkXyx2qTm
	 F2NcP6TRDh6mChc39i9eNNfJdGirnC14YUR7pXaHmtIxm1aPvCDWuyYEk8vqk1r9vsjJO
	 ta6OEkYP3iusBXPJUuMecib//on7N9ZbRzoQW30bGQ1OBo7GUsiSL33sS9zwg/2FbbBcv
	 sf63csQ0t9NAdpcnlB3C121S5GWTXQsmRyzRkJLPobVnJF9eUAnL8wxh+TyARtx06UE39
	 Gdfm17VheWA4LHSct4yKSh5zgGmgoH4s556YxL65qj80C+nyUoaQMM3anORPNfpfXPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hybXMa1WlNjBVDmGnV0kGdda+Aoeg61K0aijBSeJK0M=;
	b=KsXZ6j/cNcyWzu9aQkxiDqS2WbdeSA7S2cTvbzS/Afe3uiIiGeG/EaX0ohFWeLVAPcSR
	 u7YIc54YbXRc4tiNBQvpFhqjDVZbRA1xmiXpCuEzQjZxoa0cJqzMdkiN/o0InweubnAw1
	 obNxIfmgnNDV7UWASI+ovRns70+oyot940EdccsigEW73OxgcHGCWTuVTugGYEPXgfFjm
	 Aqm4mFIaNFTuBnorKnpu/JbAb3vB+VnABc4w/a5eSkDNnq3B12Z3sy5J70Lp9IPtX9rnK
	 uVQMvSSttLREGivD3Hw+0ef72sri7R/chQ8yFGPXoATunObhyS+mquObTQPVQP+Gi4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SUvLc1Dj;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF7B5606A31D
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 03:34:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF7B5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SUvLc1Dj
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0634667aaso2741375ad.0
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 19:34:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796873660; x=1797478460; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hybXMa1WlNjBVDmGnV0kGdda+Aoeg61K0aijBSeJK0M=;
        b=SUvLc1DjBLi1HtYi++LOCDGq5vbhFMe+naCkOO2bPFSd7dd2ybUiFS+DClwgfTzR/H
         osb9wVwhSUaTp6s3RBJfo9oU9CkXvy7X4IvP1svYpS8ZYSG13/8msSbAbrJWWHxWgoJs
         RMpkFxv+I6gp8Jp/G4jr5kTEF2d6Y8tYnml88dCT7Y0m20+zib+F+M5yFqhGxRtkN+9B
         PYdvaQIcEFqco79Jzl4pcFCCxAVpiOyjYkulsvzpUsOIchbKAL2gENZd+ecPDlhiV1U+
         1F9XINuztyJ0yeqJJUQz2/ZFN2EA237906a+Z6AfCkzhODzPraA/wnc+GziCAeokpGQN
         9afg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873660; x=1797478460;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hybXMa1WlNjBVDmGnV0kGdda+Aoeg61K0aijBSeJK0M=;
        b=lrOG4LRvO8UdYsRjoQQ/2VbADh81X1VFH1zaprj1jphfDgQKTv2fL8NUNRjjRahtAQ
         69IQJ7i+P2vO4DHQUb1GeOoql2dlnCj/4HJUAV3qWNlR5N1RhVPhcxvVKrhBNUHO4hY7
         2mWFUIcU1zukjUtjcKz1CzQ3jV2GACAPnnK7JN46Gu7dfP3QoOS9OM7dwvx4EFM3XQ0o
         sJTcXNcdgZ2f8GERyts6c1pZmxT0QrrfHXucxUSe+4VCA+oKQ/f5H5ReZGYOFa14FeUF
         StB9N96ATnkixXfcO1qohbRXVdY6R+SnGo5IHGpHMlWtxjAxq37ukvQOIjyqJqCdtxgo
         O4fw==
X-Forwarded-Encrypted: i=1; AL+hErEDxC/xTscUDBSu5zhM9p3iSFxAHus5G8xab/ILq5s20aGGdrmk00vFy18AWOlF5nkWRNAyfazn8TTvCdH0pQY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMjaPpgsYMoGrMrZvw2KFAFN31GqoaNZpWNCVGV077u/7B19xV
	vHmQnHnSQ+2+UWev/PLqJkhhGXHPHgmgNVU/G4nVtomobudnRu1cwfLX
X-Gm-Gg: AZFdTZf4bb3+ZxK+Ln/ztyUxlKJ4L4JAB74n+soV3RfvVtFP9csxzMiou3ZV4InCWLD
	z+eZULUK34zbjss2QroQIyPkhNPrB8wv/yhwWF6llILEovAZ301kMz23VRaRHAHisVRP474jjFp
	418E9e7mM2ZwwvmEoweSnwAWPkIFmu3eMa5mR6bX77MJeQpxNhs8ufDN340SsehZpD3ex7bjyjv
	SOvwoN6VdppQuH2iEffKLWfk75JVzN4bLNYNgfAnr8zRE8gCQ4V5NqGyHFgiiREIDDGSWz86oKa
	nUW89zfvitDUapot9eDwmykhTwYLvLGBmQcAq8O5EUKLDkG0KjsxfzpF4J6yKGAvuYmYyzZHpN5
	RteHPE3PlWbVK5tubdqaHQXEQVe95xuepZ1g1XGLsfb8SqmktpuEnwSmVfpA2ttLrcaXIZCTc6x
	iGY0xnLh8aehqFxN5t1uPv2iNDe1UAnfw+6Rfgd+ehjg7+cpJ2Tew52VdXLEws5w+D/+FlXgqNx
	UpPekQWTUUG0IIa3pXRd8lVNbDoxy3tZF/+hgp9+N3Jw8xSh+Ui6y5BeNZj9WE1sGp19hGan6KK
	wnvVa37deJqeaXFcJH+VLsAPoWU4hZEhl7RcwT4qlFo1OYv0EtIT/JhUAnbq/llgNjHpnQ==
X-Received: by 2002:a17:903:2acb:b0:2dd:c100:2521 with SMTP id d9443c01a7336-2f457390430mr9808395ad.42.1796873660071;
        Wed, 09 Dec 2026 19:34:20 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3347a3sm28479055ad.1.2026.12.09.19.34.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:34:19 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Miklos Szeredi <miklos@szeredi.hu>
Cc: david@exe.dev,
	"Darrick J. Wong" <djwong@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	Joanne Koong <joannelkoong@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	fuse-devel@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [PATCH 0/2] fuse: fix data loss when writeback races a write-through extending write
Date: Thu, 10 Dec 2026 11:33:39 +0800
Message-ID: <20261210033339.501928-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAJfpeguFtWEh0U-f7OOxR=v7bWCx50-Hsgqujn-KyTVrMKoL7g@mail.gmail.com>
References: <20261127-b4-fuse-wt-eof-v1-0-e055e2af652d@exe.dev> <CAJfpeguFtWEh0U-f7OOxR=v7bWCx50-Hsgqujn-KyTVrMKoL7g@mail.gmail.com>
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

The deadlock sashiko describes is real: I can reproduce it on v1, on
x86_64 and on ARM32, but not with the selftest. Its server does not
answer FUSE_INIT with FUSE_BIG_WRITES, so fuse_fill_write_pages() never
builds a multi-folio write.

The reproducer is the selftest's own server with FUSE_BIG_WRITES added
to its INIT reply, nothing else changed (no delays). The file is 5120
bytes (4 KiB pages, so EOF inside page 1). One thread loops: store to
both pages through a shared mmap, then
sync_file_range(fd, 0, 8192, SYNC_FILE_RANGE_WRITE). The other loops:
store to both pages, pwrite() of 5120 bytes at offset 100 (page 0 to
past EOF, still inside page 1), ftruncate() back to 5120. In QEMU (TCG,
2 CPUs) v1 hangs: on x86_64 (q35) none of 5 runs of 15 s finished, on
ARM32 (ast2600-evb, Cortex-A7) the one run I made hung. The stuck tasks,
from sysrq-w on a later x86_64 run and the hung task detector on ARM32,
are the two in the report:

  pwrite:          folio_wait_writeback <- fuse_perform_write
  sync_file_range: folio_wait_bit_common <- writeback_iter <-
                   iomap_writepages <- fuse_writepages

On v7.4-rc6 without the patches, the same test ran 5 of 5 runs to the
end on both architectures (about 11,000 writes per run on x86_64).

For the data loss itself, passes out of 50 runs of
write_extend_eof_test per kernel:

                                  x86_64          ARM32
                                  base   v1       base   v1
  extend_beside_writeback         0      50       0      50
  each of the five older cases    50     50       50     50

So it reproduces on ARM32 as well, and v1 fixes it there. I can send
the deadlock test as a selftest case if it is useful for v2.

-- 
This reply was prepared with the help of an AI coding assistant
(Claude); I reviewed it.
