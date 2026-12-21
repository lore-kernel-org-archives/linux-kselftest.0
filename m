Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797888954;
	b=scb0lRBgnHFAh3UVgHsZazIVds0PZeOah+S5/hOQlj2AI4d0PceebzBmGjSoE+6dMV8I
	 0wtqlFFe4KL7vvOAuFPFpalIBRnMD0IDZff7SEX98U3hz3DLb/QoC/FmgBNZGcYb5g4L4
	 DwOShzBVHlbiKvhyE5Zn+Cs+u5udw4Le48AdPAOUiR+1k7d/D7FWRV1c+cKvR23VseFRt
	 j+P957wUEG7xhVpRkJHPNCTL/4na6Cld7APaHzmgltaqqU07A+ZhhWLzO2N7213HK6RNV
	 itLUf7wybPqOm91vaZcOscJ/l2jQjQdOZyhxLlLbV7j3acAnAVMNKHWrMMnpMCHrDPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797888954;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=2/1voVrwJE4YbhRgmnSmPFIy+tP3NvEAzKhj9Tfcq0Y=;
	b=pjoowsmscCRyD2CUyCd5zQxxEARPP1w74hICDhtaPndDztQRQ7xhIvnl5Kz3/v6S1CGg
	 Pqb7cZrX9OdsFxqO9AVwzZA0xSsN9fxUSQFPpkh8vejt4y3/7LnBLC1dJYlAJezCtXpbg
	 IsLpYIn570Q4OEjdAuG9iflILfnlXB8SzyCHoFny81TrzasACIHBjTlr70tCw0LZgBV7w
	 teZHooJQW9IZq1qM+4faDwXOPx7pYV0gWN3crXVfWEap7pMeQeMTnrXvKATSrli1yDzH7
	 Fc33yCncGTjHxefVd5aSmgVSvjjBikmpklhla0n5vQhM9vrTV7FieVvW4acBz+ouLPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SbGLKf6D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 481AF606A68F;
	Mon, 21 Dec 2026 21:35:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SbGLKf6D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 219521F000E4;
	Mon, 21 Dec 2026 21:35:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797888954;
	bh=2/1voVrwJE4YbhRgmnSmPFIy+tP3NvEAzKhj9Tfcq0Y=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=SbGLKf6DAPlSkgad5HCQ4epsAj6ls/CLv6RAe8d0/OHxd4PUDvDXITTZTovJXtGxp
	 mZqKJdwgIfUp0k66vDqhxovK16DXklegO/TrjazpOp0sHIh5KThOcRFZy9+/WfSfqI
	 SS3GyRZfY94kgr6msojbCLnYp4SJ0YJuHYe4yIzDCtkaalF5hqLyKh3p3ov0yp86Am
	 HSneYBNMTPP2mXb6u0JEmF1IKQcsza9C8xzWp/Jgn2yZRROr4Aah3RXcLvK+SC7QyO
	 Rk7/ACIqGAs3WwS1Rlu+sVbwf9MoqQonDA75QEIwO1nYAaapOwQ6WrfKQXYK6Dim0A
	 1aYNmmLQkb/AA==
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
Subject: Re: [PATCH v3 3/8] liveupdate: add sysfs counters for incoming
 sessions and files
From: Pasha Tatashin <tatashin@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
 Baoquan He <baoquan.he@linux.dev>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, kernel-team@meta.com, 
 Breno Leitao <leitao@debian.org>, sashiko-bot@kernel.org
In-Reply-To: <cb8c6c559f619b4d30f9588a0a2e09a4738dc7dc.1797802756.git.chris@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <cb8c6c559f619b4d30f9588a0a2e09a4738dc7dc.1797802756.git.chris@chrisdown.name>
Date: Mon, 21 Dec 2026 16:35:44 -0500
Message-Id: <179788894483.2551658.7543600994601118990.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=8757; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=qoBZo+r8N7N/GQhBLNqm71wtCKlpjuzmL29tT+GTpI0=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKZuzPDT8d5pHvkb5Lw1RlFwW8t/jaVvFbpZ6m
 DnQmX0KVNOJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCaymbswAKCRC7dyhM23N6
 3kNpEACvY3EwiGUYnPgcGSwhJjfZezdSZm7TP12L4FmCPZpCHyDR51OGD5QfBNZozOMneJC13xN
 hVcunQozmrpMHLz1nOY/+ThQU7jBk6TFc88XHEggd5onM9+lv0L3l+iSnLtapHsOmDwAroZ/XtQ
 SWRg0gZ1SK5G9PllJuCuae0KKOwDwtdxXYhd6NXNIkkdGoKXxBtiEhjb7Ez4RWhA4kpyGBRFP26
 zz6WyNitp5ZtJaJYiUGeXZSnJNV6qgrBO1NzmGVeHxMJPLmMT2LLrpAE6BCuBBNgC+Ou8Ryb/Fy
 KmtTAydpe6gE9l9dcVUzO8v+JADhCZSOMkejuWxpZU0l0tgneraF6B27Zbams9oFA5MoIb8sq++
 SebBIiCgJJ4UH+gszhIRwYbuJ7Mr8+/lSWadC/3FyyuhSTmqUvbLPqz3j4ImnVHghuwBv8joVhb
 YN76oWdbVHm0GRJw7nVvhDKvoQ7EKe53p/DxDNph0IkEwk0Wu5XTlH8jZSmrDULHkNEwc+vH4oh
 2eEDXnGr6YQ4aFfSflmqlIEBG5wL/sW7+1MycuFIvPSSkzT/u3Rj1ZSzDhlsG/EuY3rEyv2vYQf
 39re0kVBiIhPNfMakQT5LlqZ9V+AQTqnqfDYHB9ye53ZcJYvmvO3tc6y7cwcsm6Ipu2E7r1Zunv
 xNRZupcCcpoAOVQ==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

> Our rollout also needs to stop if a file can't be retrieved, and we want
> to track files that userspace never asks for.
> 
> Today the process that tries a retrieve sees its error, but a fleet
> collector can't see that error or tell whether a session went
> unclaimed.
> 
> Add counters for the incoming sessions and files to
> /sys/kernel/liveupdate/incoming/, with a directory each for sessions and
> files, so either can grow more attributes later:
> 
>     sessions/count
>     files/count
>     files/retrieved
>     files/failed
>     files/dropped
> 
> A collector can stop the rollout on files/failed > 0, and track files
> that were dropped or are still held. The session owner already knows
> which VM or service it belongs to, so there is no need to expose session
> names.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  .../ABI/testing/sysfs-kernel-liveupdate       | 24 +++++++++-
>  Documentation/userspace-api/liveupdate.rst    |  7 +++
>  kernel/liveupdate/luo_file.c                  | 16 ++++++-
>  kernel/liveupdate/luo_internal.h              | 18 +++++++-
>  kernel/liveupdate/luo_session.c               |  4 ++
>  kernel/liveupdate/luo_sysfs.c                 | 45 +++++++++++++++++++
>  6 files changed, 110 insertions(+), 4 deletions(-)
>
> diff --git a/Documentation/ABI/testing/sysfs-kernel-liveupdate b/Documentation/ABI/testing/sysfs-kernel-liveupdate
> index 928459c95d81..1f9facc38bd8 100644
> --- a/Documentation/ABI/testing/sysfs-kernel-liveupdate
> +++ b/Documentation/ABI/testing/sysfs-kernel-liveupdate
> @@ -2,7 +2,7 @@ What:		/sys/kernel/liveupdate/incoming/
>  Date:		Dec 2026
>  Contact:	liveupdate@lists.linux.dev
>  Description:
> -		Incoming Live Update Orchestrator (LUO) state.
> +		Incoming Live Update Orchestrator (LUO) state and counters.
>  		Present when live update is enabled. Each attribute is read
>  		independently.
>  Users:		system monitoring
> @@ -20,3 +20,25 @@ Description:	read only
>  		"failed"        Deserialization failed. Opening
>  		                /dev/liveupdate returns -EIO.
>  Users:		system monitoring
> +
> +What:		/sys/kernel/liveupdate/incoming/sessions/count
> +What:		/sys/kernel/liveupdate/incoming/files/count
> +Date:		Dec 2026
> +Contact:	liveupdate@lists.linux.dev
> +Description:	read only
> +		Number of sessions deserialized and number of files in
> +		those sessions, respectively. Counts can be partial while
> +		incoming/state is "pending" or after it changes to "failed".
> +Users:		system monitoring

If we populate these in luo_session_setup_incoming() (see below), this 
simplifies to the number of sessions and files handed over by the 
previous kernel (as recorded in the incoming session metadata), with no 
partial-count caveat since both are fixed before sysfs is exposed.

> +
> +What:		/sys/kernel/liveupdate/incoming/files/retrieved
> +What:		/sys/kernel/liveupdate/incoming/files/failed
> +What:		/sys/kernel/liveupdate/incoming/files/dropped
> +Date:		Dec 2026
> +Contact:	liveupdate@lists.linux.dev
> +Description:	read only
> +		Number of successful retrieves, permanent retrieve failures,
> +		and files discarded at session finish without a recorded
> +		retrieve outcome, respectively. Retrieves and failures are
> +		counted when they occur.
> +Users:		system monitoring

Please add: Each file is counted once, when its retrieve outcome is 
recorded or at session finish; lookups of unknown tokens are not 
counted.

> diff --git a/Documentation/userspace-api/liveupdate.rst b/Documentation/userspace-api/liveupdate.rst
> index cdd74627ab75..d9d7b5f9a39b 100644
> --- a/Documentation/userspace-api/liveupdate.rst
> +++ b/Documentation/userspace-api/liveupdate.rst
> @@ -45,6 +45,13 @@ For details, see:
>  - `sd_pid_notify_with_fds(3)
>    <https://www.freedesktop.org/software/systemd/man/latest/sd_pid_notify_with_fds.html>`_
>  
> +Monitoring
> +==========
> +
> +``/sys/kernel/liveupdate/incoming`` allows monitoring of incoming session
> +and file retrievals without opening ``/dev/liveupdate``.
> +See Documentation/ABI/testing/sysfs-kernel-liveupdate for the sysfs ABI.
> +
>  See Also
>  ========
>  
> diff --git a/kernel/liveupdate/luo_file.c b/kernel/liveupdate/luo_file.c
> index 9bda37b0dc4f..441b1494777a 100644
> --- a/kernel/liveupdate/luo_file.c
> +++ b/kernel/liveupdate/luo_file.c
> @@ -545,6 +545,16 @@ void luo_file_unfreeze(struct luo_file_set *file_set,
>  	memset(file_set_ser, 0, sizeof(*file_set_ser));
>  }
>  
> +/* Record the first retrieve result. A negative status is permanent. */
> +static void luo_file_set_retrieve_status(struct luo_file *luo_file, int status)
> +{
> +	luo_file->retrieve_status = status;
> +	if (status > 0)
> +		atomic_long_inc(&luo_incoming_stats.files.retrieved);
> +	else
> +		atomic_long_inc(&luo_incoming_stats.files.failed);
> +}
> +
>  /**
>   * luo_retrieve_file - Restores a preserved file from a file_set by its token.
>   * @file_set: The file_set from which to retrieve the file.
> @@ -613,7 +623,7 @@ int luo_retrieve_file(struct luo_file_set *file_set, u64 token,
>  	err = luo_file->fh->ops->retrieve(&args);
>  	if (err) {
>  		/* Keep the error code for later use. */
> -		luo_file->retrieve_status = err;
> +		luo_file_set_retrieve_status(luo_file, err);
>  		return err;
>  	}
>  
> @@ -627,7 +637,7 @@ int luo_retrieve_file(struct luo_file_set *file_set, u64 token,
>  			  luo_file->file, GFP_KERNEL));
>  
>  	*filep = luo_file->file;
> -	luo_file->retrieve_status = 1;
> +	luo_file_set_retrieve_status(luo_file, 1);
>  
>  	return 0;
>  }
> @@ -724,6 +734,8 @@ int luo_file_finish(struct luo_file_set *file_set)
>  					   struct luo_file, list);
>  
>  		luo_file_finish_one(file_set, luo_file);
> +		if (!luo_file->retrieve_status)
> +			atomic_long_inc(&luo_incoming_stats.files.dropped);
>  
>  		if (luo_file->file) {
>  			xa_erase(&luo_preserved_files,
> diff --git a/kernel/liveupdate/luo_internal.h b/kernel/liveupdate/luo_internal.h
> index 964261c55975..41bc1a312d8e 100644
> --- a/kernel/liveupdate/luo_internal.h
> +++ b/kernel/liveupdate/luo_internal.h
> @@ -92,11 +92,27 @@ enum luo_incoming_state {
>  };
>  
>  /**
> - * struct luo_incoming_stats - Incoming session state
> + * struct luo_incoming_stats - Incoming session state and counters
>   * @state: Deserialization state.
> + * @sessions: Session counters.
> + * @sessions.count: Sessions deserialized.
> + * @files: File counters.
> + * @files.count: Files in deserialized sessions.
> + * @files.retrieved: Files retrieved.
> + * @files.failed: Permanent retrieve failures.
> + * @files.dropped: Files discarded without a retrieve outcome.
>   */
>  struct luo_incoming_stats {
>  	enum luo_incoming_state state;
> +	struct {
> +		atomic_long_t count;
> +	} sessions;
> +	struct {
> +		atomic_long_t count;
> +		atomic_long_t retrieved;
> +		atomic_long_t failed;
> +		atomic_long_t dropped;
> +	} files;
>  };

If sessions.count and files.count are written once (see below), they can 
be plain u64 instead of atomic_long_t.

Nit: IWYU, please include <linux/atomic.h> directly in luo_internal.h 
and luo_file.c.

>  
>  extern struct luo_incoming_stats luo_incoming_stats;
> diff --git a/kernel/liveupdate/luo_session.c b/kernel/liveupdate/luo_session.c
> index 382177c1bc04..fd9cd81f4255 100644
> --- a/kernel/liveupdate/luo_session.c
> +++ b/kernel/liveupdate/luo_session.c
> @@ -582,6 +582,10 @@ static int luo_session_deserialize_one(struct luo_session_header *sh,
>  		return err;
>  	}
>  
> +	atomic_long_inc(&luo_incoming_stats.sessions.count);
> +	atomic_long_add(session->file_set.count,
> +			&luo_incoming_stats.files.count);
> +

Let's compute them once in luo_session_setup_incoming() right after 
kho_block_set_restore():

  kho_block_set_it_init(&it, &sh->block_set);
  while ((ser = kho_block_set_it_read_entry(&it))) {
          luo_incoming_stats.sessions.count++;
          luo_incoming_stats.files.count += ser->file_set_ser.count;
  }

Because luo_session_setup_incoming() runs in early_initcall before SMP 
and before sysfs is exposed, both counts become immutable u64s with no 
atomics, no partial counts, and no ordering gap with incoming/state 
(here, relaxed atomic_long_* updates plus WRITE_ONCE()/READ_ONCE() on 
state don't order the counts before "deserialized", which would 
otherwise need smp_store_release()/smp_load_acquire()).

It also makes the counts visible while state is still "pending" or after 
"failed" (where a corrupt file_set_ser.count still fails on open), and 
leaves patch 2 untouched.

-- 
Pasha

