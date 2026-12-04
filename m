Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=84.16.66.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404094;
	b=RE9AYE+1Xt2nVdls0eZ6od6/hijeHO4PF2BxTHYI9SWBTnh2VaLGKHOI9hnlpD2/MeRc
	 PjaJtqZnYZxp4Csl3bsI3t2m/8H7T5jm5yS3SoAZjI79IQv4yz4ahF1mQr68M8lICz+jm
	 nATUT862HEqb1k6cd2pl5OFFWwc99Btw83HuNNTogBQOWKMrWcdNCUd9vCP5yu7eq4eKP
	 5XgeLg8xI014zG9AabREEGbYmBUTr2pg0STfcdR77YfRfWmKFuqXMCHIKWr+C2Roo4aaw
	 yq3creV4CzCv6s1/gYfX5tbAfJb0mSsS6UMCj6j/Qh81cmv6LCRrK1FBTTgktx6pxRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404094;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Infomaniak-Routing;
	bh=gP0NHW7eLual97TG0AbgZWntEvhtZyCyqakjkMfr+rE=;
	b=HXyBFBszu0/plpNwlwL3SDb7JmAppBKklwRRVEVlMHCMrq1Vrw+XbdUc3LbIKtrDzHex
	 hHT5L5yUfpvY94ubQQnKsJStNibHnpAHsZvVMOi0Mw47fsCDtSASs4M4fIWd4fvoc809e
	 MsQzBXP2bEnyv5kejpWuq2GXXwpj47ubFeIZ8z3HHKCyMkcgw7dnsl78R3FIO8yQY4XaZ
	 0H/NYWmghNhQRgrATwkcp959ghXf+gOiX5NK6PEhS1+7Nu2t3hk8J+6Pencv/yR46vagK
	 QbRnxQWpucsS3mX+J5XMzbGHg6/tlZoP/kVDOZyZDbfwqFJA9aDtHKc0IvXS4RvBrGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=digikod.net;
	spf=pass smtp.mailfrom=digikod.net;
	dkim=pass header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=VaqVejgM;
	arc=none smtp.remote-ip=84.16.66.170
Received: from smtp-42aa.mail.infomaniak.ch (smtp-42aa.mail.infomaniak.ch [84.16.66.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E10E7606A32C
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 17:08:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E10E7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=digikod.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=digikod.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=VaqVejgM
Received: from smtp-3-0001.mail.infomaniak.ch (smtp-3-0001.mail.infomaniak.ch [10.4.36.108])
	by smtp-3-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jgycQ0dPlzsCQ;
	Fri,  4 Dec 2026 18:08:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=digikod.net;
	s=20191114; t=1796404085;
	bh=gP0NHW7eLual97TG0AbgZWntEvhtZyCyqakjkMfr+rE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=VaqVejgMrQOcOIQCJxw7IdIii0pLk5Z9hA3L3kVfJkufi/QAP0uILc/dAgonI2KE1
	 xdC8F5zpG85skhx/DFkBOaC69F8u9gpHKFEw9e8PsHbtwA4Pn8G5kyi7oqSHp9AT/2
	 tocKRXcXVKnZ/F3kpKcCrKiMLowShg1tifOjDAV4=
Received: from unknown by smtp-3-0001.mail.infomaniak.ch (Postfix) with ESMTPA id 4jgycN6TH8zllC;
	Fri,  4 Dec 2026 18:08:04 +0100 (CET)
Date: Fri, 4 Dec 2026 18:08:04 +0100
From: =?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>
To: =?utf-8?Q?G=C3=BCnther?= Noack <gnoack3000@gmail.com>
Cc: =?utf-8?Q?G=C3=BCnther?= Noack <gnoack@google.com>, 
	Shuah Khan <shuah@kernel.org>, linux-security-module@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 25/27] selftests/landlock: Assert WIFEXITED() before
 checking the exit status
Message-ID: <20261204.do2Xi4yee5ah@digikod.net>
References: <20261104-selftests-refactor-v2-0-c52f23f7ce33@gmail.com>
 <20261104-selftests-refactor-v2-25-c52f23f7ce33@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261104-selftests-refactor-v2-25-c52f23f7ce33@gmail.com>
X-Infomaniak-Routing: alpha

Could you also check that waitpid() returned the child PID before
looking at status? In cred_transfer and several FS and network tests,
the wait check is still an EXPECT. If the wait fails, WIFEXITED() can
read an uninitialized or stale status. Retry the wait on EINTR where
needed.

On Wed, Nov 04, 2026 at 10:09:11PM +0100, Günther Noack wrote:
> WEXITSTATUS() is only meaningful if WIFEXITED() was true (see
> wait(2)).  Check WIFEXITED() with ASSERT, as most tests already do, so
> that a signaled child does not also produce a misleading exit status
> failure.
> 
> Signed-off-by: Günther Noack <gnoack3000@gmail.com>
> ---
>  tools/testing/selftests/landlock/base_test.c |  2 +-
>  tools/testing/selftests/landlock/fs_test.c   | 10 +++++-----
>  tools/testing/selftests/landlock/net_test.c  | 14 +++++++-------
>  3 files changed, 13 insertions(+), 13 deletions(-)
> 
> diff --git a/tools/testing/selftests/landlock/base_test.c b/tools/testing/selftests/landlock/base_test.c
> index b1a729b94e7b..4cb30b943aa8 100644
> --- a/tools/testing/selftests/landlock/base_test.c
> +++ b/tools/testing/selftests/landlock/base_test.c
> @@ -637,7 +637,7 @@ TEST(cred_transfer)
>  	}
>  
>  	EXPECT_EQ(child, waitpid(child, &status, 0));
> -	EXPECT_EQ(1, WIFEXITED(status));
> +	ASSERT_EQ(1, WIFEXITED(status));
>  	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
>  
>  	/* Re-checks ruleset enforcement. */
> diff --git a/tools/testing/selftests/landlock/fs_test.c b/tools/testing/selftests/landlock/fs_test.c
> index fe1ca9c2d949..183dfc42895c 100644
> --- a/tools/testing/selftests/landlock/fs_test.c
> +++ b/tools/testing/selftests/landlock/fs_test.c
> @@ -4640,7 +4640,7 @@ static void test_connect_to_parent(struct __test_metadata *const _metadata,
>  
>  	/* Wait for child. */
>  	ASSERT_EQ(child_pid, waitpid(child_pid, &status, 0));
> -	EXPECT_EQ(1, WIFEXITED(status));
> +	ASSERT_EQ(1, WIFEXITED(status));
>  	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
>  
>  	/* Clean up. */
> @@ -4739,7 +4739,7 @@ static void test_connect_to_child(struct __test_metadata *const _metadata,
>  
>  	/* Wait for child. */
>  	ASSERT_EQ(child_pid, waitpid(child_pid, &status, 0));
> -	EXPECT_EQ(1, WIFEXITED(status));
> +	ASSERT_EQ(1, WIFEXITED(status));
>  	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
>  }
>  
> @@ -5409,7 +5409,7 @@ TEST_F_FORK(layout1_bind, path_disconnected_rename)
>  	}
>  
>  	EXPECT_EQ(child_pid, waitpid(child_pid, &status, 0));
> -	EXPECT_EQ(1, WIFEXITED(status));
> +	ASSERT_EQ(1, WIFEXITED(status));
>  	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
>  
>  	ASSERT_EQ(0, rename(dir_s4d2, dir_s1d3))
> @@ -5431,7 +5431,7 @@ TEST_F_FORK(layout1_bind, path_disconnected_rename)
>  	}
>  
>  	EXPECT_EQ(child_pid, waitpid(child_pid, &status, 0));
> -	EXPECT_EQ(1, WIFEXITED(status));
> +	ASSERT_EQ(1, WIFEXITED(status));
>  	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
>  
>  	/*
> @@ -7985,7 +7985,7 @@ TEST_F(audit_layout1, resolve_unix)
>  	}
>  
>  	ASSERT_EQ(child_pid, waitpid(child_pid, &status, 0));
> -	EXPECT_EQ(1, WIFEXITED(status));
> +	ASSERT_EQ(1, WIFEXITED(status));
>  	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
>  
>  	EXPECT_EQ(0, matches_log_fs_extra(_metadata, self->audit_fd,
> diff --git a/tools/testing/selftests/landlock/net_test.c b/tools/testing/selftests/landlock/net_test.c
> index 51bcb4740dde..e194fd78d8a1 100644
> --- a/tools/testing/selftests/landlock/net_test.c
> +++ b/tools/testing/selftests/landlock/net_test.c
> @@ -903,7 +903,7 @@ static void test_bind_and_connect(struct __test_metadata *const _metadata,
>  	}
>  
>  	EXPECT_EQ(child, waitpid(child, &status, 0));
> -	EXPECT_EQ(1, WIFEXITED(status));
> +	ASSERT_EQ(1, WIFEXITED(status));
>  	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
>  
>  	/* Closes connection, if any. */
> @@ -1274,7 +1274,7 @@ TEST_F(protocol, connect_unspec)
>  	}
>  
>  	EXPECT_EQ(child, waitpid(child, &status, 0));
> -	EXPECT_EQ(1, WIFEXITED(status));
> +	ASSERT_EQ(1, WIFEXITED(status));
>  	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
>  
>  	/* Closes connection, if any. */
> @@ -1373,7 +1373,7 @@ TEST_F(protocol, tcp_fastopen)
>  	}
>  
>  	EXPECT_EQ(child, waitpid(child, &status, 0));
> -	EXPECT_EQ(1, WIFEXITED(status));
> +	ASSERT_EQ(1, WIFEXITED(status));
>  	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
>  
>  	if (client_fd != bind_fd)
> @@ -1528,7 +1528,7 @@ TEST_F(protocol, sendmsg_dgram)
>  		_exit(_metadata->exit_code);
>  	}
>  	EXPECT_EQ(child, waitpid(child, &status, 0));
> -	EXPECT_EQ(1, WIFEXITED(status));
> +	ASSERT_EQ(1, WIFEXITED(status));
>  	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
>  
>  	/*
> @@ -1571,7 +1571,7 @@ TEST_F(protocol, sendmsg_dgram)
>  		return;
>  	}
>  	EXPECT_EQ(child, waitpid(child, &status, 0));
> -	EXPECT_EQ(1, WIFEXITED(status));
> +	ASSERT_EQ(1, WIFEXITED(status));
>  	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
>  
>  	/*
> @@ -1642,7 +1642,7 @@ TEST_F(protocol, sendmsg_dgram)
>  		return;
>  	}
>  	EXPECT_EQ(child, waitpid(child, &status, 0));
> -	EXPECT_EQ(1, WIFEXITED(status));
> +	ASSERT_EQ(1, WIFEXITED(status));
>  	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
>  
>  	/*
> @@ -1677,7 +1677,7 @@ TEST_F(protocol, sendmsg_dgram)
>  		_exit(_metadata->exit_code);
>  	}
>  	EXPECT_EQ(child, waitpid(child, &status, 0));
> -	EXPECT_EQ(1, WIFEXITED(status));
> +	ASSERT_EQ(1, WIFEXITED(status));
>  	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
>  }
>  
> 
> -- 
> 2.56.0
> 
> 
